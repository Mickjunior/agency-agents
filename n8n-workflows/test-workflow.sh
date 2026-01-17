#!/bin/bash

# Multi-Agent Orchestrator テストスクリプト
# 使い方: ./test-workflow.sh <webhook-url>

WEBHOOK_URL="${1:-http://localhost:5678/webhook/chat}"

echo "🧪 Multi-Agent Orchestrator テスト"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Webhook URL: $WEBHOOK_URL"
echo ""

# テストケース1: フロントエンド開発（単一エージェント）
echo "📌 テストケース1: フロントエンド開発"
echo "期待: Frontend Developer が選択される"
echo ""
curl -X POST "$WEBHOOK_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "message": "Reactでダッシュボードコンポーネントを作りたい"
  }' | jq '.'

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
sleep 2

# テストケース2: フルスタック開発（複数エージェント）
echo "📌 テストケース2: フルスタック開発"
echo "期待: Frontend Developer + Backend Architect が選択される"
echo ""
curl -X POST "$WEBHOOK_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "message": "ユーザー認証機能を作りたい。フロントエンドとバックエンドの両方が必要です。"
  }' | jq '.'

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
sleep 2

# テストケース3: マーケティング戦略（複数エージェント）
echo "📌 テストケース3: マーケティング戦略"
echo "期待: Growth Hacker + Analytics Reporter が選択される"
echo ""
curl -X POST "$WEBHOOK_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "message": "新機能のローンチキャンペーンを計画して、効果を測定したい"
  }' | jq '.'

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
sleep 2

# テストケース4: プロダクト開発（3エージェント）
echo "📌 テストケース4: プロダクト開発全体"
echo "期待: 複数の専門エージェントが選択される"
echo ""
curl -X POST "$WEBHOOK_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "message": "モバイルアプリを開発して、App Storeでリリースし、ユーザー獲得のマーケティングを行いたい"
  }' | jq '.'

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
sleep 2

# テストケース5: デザイン・UX（複数エージェント）
echo "📌 テストケース5: デザイン・UX改善"
echo "期待: UI Designer + UX Researcher が選択される"
echo ""
curl -X POST "$WEBHOOK_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "message": "アプリのUIを改善したい。まずユーザー調査が必要です。"
  }' | jq '.'

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
sleep 2

# テストケース6: DevOps・インフラ（単一エージェント）
echo "📌 テストケース6: DevOps・インフラ"
echo "期待: DevOps Automator が選択される"
echo ""
curl -X POST "$WEBHOOK_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "message": "CI/CDパイプラインを構築して、自動デプロイを実現したい"
  }' | jq '.'

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
sleep 2

# テストケース7: QA・テスト（複数エージェント）
echo "📌 テストケース7: QA・テスト戦略"
echo "期待: QA Specialist + Frontend Developer が選択される可能性"
echo ""
curl -X POST "$WEBHOOK_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "message": "E2Eテストを書いて、Reactコンポーネントのテストカバレッジを上げたい"
  }' | jq '.'

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

echo "✅ 全テスト完了！"
