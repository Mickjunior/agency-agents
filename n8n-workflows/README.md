# 🤖 Multi-Agent Orchestrator - n8n Workflow

**自動的に適切なAIエージェントを選択し、複数エージェントの回答を統合する高度なワークフロー**

## 📋 概要

このn8nワークフローは、ユーザーの入力内容を分析して自動的に最適なAIエージェント（1〜3個）を選択し、各エージェントの専門知識を活用して統合された高品質な回答を生成します。

### 🎯 主な機能

- **インテリジェントなエージェント選択**: Claude APIが入力内容を分析し、最適なエージェントを自動選択
- **並列処理**: 複数のエージェントが同時に処理を実行（高速化）
- **回答統合**: Master Orchestratorが全エージェントの回答を統合し、一貫性のある最終回答を生成
- **15種類の専門エージェント**: Frontend、Backend、Marketing、UX、QAなど多様な専門家が利用可能

## 🏗️ ワークフロー構造

```
📥 Webhook Input (POST /chat)
    ↓
🔍 Agent Selector (Claude API)
    - 入力内容を分析
    - 適切なエージェント1〜3個を選択
    ↓
⚙️ Prepare Agent Execution
    - エージェント定義ファイルを読み込み
    - 並列実行の準備
    ↓
🤖 Execute Agent (並列処理)
    - 各エージェントがClaude APIで回答生成
    - エージェントのペルソナ・専門知識を活用
    ↓
📊 Aggregate Agent Responses
    - 全エージェントの回答を収集
    ↓
🎯 Synthesize Final Response (Claude API)
    - Master Orchestratorが統合回答を生成
    - 矛盾点の解消とベストプラクティスの抽出
    ↓
📤 Return Response (JSON)
```

## 🚀 セットアップ手順

### 前提条件

1. **n8n** がインストールされていること（セルフホスト or n8n Cloud）
2. **Anthropic API Key** を取得していること
3. **agency-agents** リポジトリがクローンされていること

### 手順1: エージェントファイルの配置

```bash
# エージェントファイルをn8nからアクセス可能な場所に配置
cp -r agency-agents/* ~/.claude/agents/

# または、n8nのデータディレクトリに配置
mkdir -p ~/.n8n/agents
cp -r agency-agents/* ~/.n8n/agents/
```

### 手順2: n8nでワークフローをインポート

1. n8nを開く（http://localhost:5678 or n8n Cloud）
2. **Workflows** → **Import from File** をクリック
3. `n8n-workflows/multi-agent-orchestrator.json` を選択
4. インポート完了

### 手順3: Anthropic API認証情報の設定

1. ワークフロー内の **Agent Selector** ノードをクリック
2. **Credentials** → **Create New Credential** をクリック
3. **Anthropic API** を選択
4. API Keyを入力して保存
5. 同様に **Execute Agent** と **Synthesize Final Response** ノードにも同じ認証情報を設定

### 手順4: エージェントファイルパスの調整

**Prepare Agent Execution** ノードのコードを編集：

```javascript
// この行を環境に合わせて変更
const agentsBasePath = '/home/user/.claude/agents'; // ← あなたのパスに変更
```

### 手順5: ワークフローをアクティブ化

1. ワークフロー右上の **Inactive** トグルをクリック
2. **Active** に変更
3. Webhook URLが表示される（例: `https://your-n8n.com/webhook/chat`）

## 📝 使用方法

### API経由で呼び出し

```bash
curl -X POST https://your-n8n.com/webhook/chat \
  -H "Content-Type: application/json" \
  -d '{
    "message": "Reactでダッシュボードを作りたい。バックエンドAPIも必要です。"
  }'
```

### レスポンス例

```json
{
  "success": true,
  "userMessage": "Reactでダッシュボードを作りたい。バックエンドAPIも必要です。",
  "selectedAgents": "Frontend Developer, Backend Architect",
  "agentCount": 2,
  "synthesizedResponse": "【統合されたアーキテクチャ提案】\n\n## フロントエンド (Frontend Developer より)\n- React + TypeScript でダッシュボードを構築\n- TanStack Query でAPI通信とキャッシング\n- Recharts でデータビジュアライゼーション\n- Tailwind CSS でレスポンシブデザイン\n\n## バックエンド (Backend Architect より)\n- Node.js + Express でRESTful API\n- PostgreSQL でデータ永続化\n- Redis でセッション管理とキャッシング\n- JWT認証でセキュリティ確保\n\n## 推奨アーキテクチャ\n両エージェントの提案を統合し、以下の構成を推奨します...",
  "timestamp": "2024-01-17T10:30:00Z"
}
```

## 🧪 テストケース

### ケース1: シンプルな質問（単一エージェント）

```json
{
  "message": "CSSでセンタリングする方法を教えて"
}
```

**期待**: Frontend Developer が選択される

### ケース2: 複合的な質問（複数エージェント）

```json
{
  "message": "新機能のマーケティング戦略を立てて、ユーザー数を測定したい"
}
```

**期待**: Growth Hacker + Analytics Reporter が選択される

### ケース3: プロジェクト全体（3エージェント）

```json
{
  "message": "モバイルアプリを作って、App Storeで上位にランクインさせたい"
}
```

**期待**: Mobile App Builder + App Store Optimizer + Marketing Strategist が選択される

## 🎨 カスタマイズ

### エージェントの追加

1. 新しいエージェントのマークダウンファイルを作成
2. `~/.claude/agents/` に配置
3. **Prepare Agent Execution** ノードの `agentMap` に追加：

```javascript
const agentMap = {
  "Frontend Developer": "engineering/engineering-frontend-developer.md",
  "Your New Agent": "category/your-new-agent.md", // ← 追加
  // ...
};
```

4. **Agent Selector** ノードのプロンプトに追加：

```
Available agents:
1. Frontend Developer - React/Vue/Angular, UI, performance optimization
16. Your New Agent - Description here
```

### 温度パラメータの調整

- **Agent Selector**: `temperature: 0.3` （低温度 = より決定的）
- **Execute Agent**: `temperature: 0.7` （中温度 = バランス）
- **Synthesize Final Response**: `temperature: 0.5` （中温度）

### 最大トークン数の調整

各Claude APIノードで `maxTokens` を変更可能：

- Agent Selector: 1000（エージェント選択のみ）
- Execute Agent: 4000（詳細な回答）
- Synthesize Final Response: 8000（統合回答）

## 🔧 トラブルシューティング

### エラー: "Agent definition not found"

**原因**: エージェントファイルが見つからない

**解決策**:
1. `agentsBasePath` が正しいか確認
2. エージェントファイルが配置されているか確認
3. ファイルパーミッションを確認（読み取り可能か）

### エラー: "Failed to parse agent selection"

**原因**: Claude APIの回答がJSON形式でない

**解決策**:
1. Agent Selectorのプロンプトを確認
2. temperatureを下げる（0.1〜0.3）
3. フォールバックエージェントが自動選択される

### パフォーマンスが遅い

**原因**: 複数エージェントの逐次実行

**解決策**:
1. n8nの並列実行設定を確認
2. Claude APIのレート制限を確認
3. 不要なエージェントを減らす（最大3個推奨）

## 📊 パフォーマンス

- **単一エージェント**: 約3〜5秒
- **2エージェント**: 約5〜8秒（並列処理）
- **3エージェント**: 約7〜12秒（並列処理）

## 🔐 セキュリティ

- Webhook URLは公開しないこと（API Keyなどで保護推奨）
- n8nの認証機能を有効化
- Anthropic API Keyは環境変数で管理

## 📚 次のステップ

1. **Slackと連携**: Slack Botとして利用
2. **Discord Bot**: Discord統合
3. **ストリーミング対応**: Claude APIのストリーミングを使用
4. **履歴保存**: データベースに会話履歴を保存
5. **マルチテナント**: ユーザーごとの設定管理

## 🤝 コントリビューション

改善提案やバグ報告は [GitHub Issues](https://github.com/yourusername/agency-agents/issues) へ！

## 📄 ライセンス

MIT License - 自由に使用・改変してください。

---

**作成者**: The Agency - 51 AI Specialist Agents
**ワークフローバージョン**: 1.0.0
**最終更新**: 2024-01-17
