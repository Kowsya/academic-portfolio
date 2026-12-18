#!/bin/bash
# Run inside your cloned academic-portfolio folder (Git Bash on Windows works).
set -e

echo "1/3 Renaming existing folders..."
git mv 06-MLOps                                  03-MLOps-ADAPT-SHIELD
git mv 08-MakersMart                             07-BCA-Final-Year-MakersMart
git mv 05-Reinforcement-Learning                 08-Reinforcement-Learning
git mv 04-Deep-Learning-and-GenAI                09-Deep-Learning-and-GenAI
git mv 07-Machine-Translation                    12-Machine-Translation
git mv 03-Fundamentals-of-NLP/POS-Tagger-Hindi   13-NLP-Hindi-POS-Tagger
git mv 03-Fundamentals-of-NLP/NLTK-Case-Study    14-NLP-NLTK-Case-Study
git mv 02-Pattern-Recognition-and-ML             15-Pattern-Recognition-and-ML
git mv 01-Mathematical-Foundations-for-AI        16-Mathematical-Foundations-for-AI
# the old NLP overview README is no longer needed once both projects moved out
git rm -q 03-Fundamentals-of-NLP/README.md

echo "2/3 Creating folders for the new projects..."
make() {  # folder | title | subject | repo url | live url (optional)
  mkdir -p "$1"
  {
    echo "# $2"
    echo
    echo "**Subject:** $3"
    echo
    echo "> Add a 2-3 line summary of what the project does and the main result."
    echo
    echo "## Links"
    echo "- 💻 Code: $4"
    [ -n "$5" ] && echo "- 🚀 Live demo: $5"
    echo
    echo "## Files in this folder"
    echo "- \`report.pdf\` (add your report here)"
    echo "- \`presentation.pptx\` (optional)"
  } > "$1/README.md"
}
make 01-Agentic-AI-KonkanBite              "KonkanBite"       "Agentic AI"                 "https://github.com/Kowsya/KonkanBite"
make 02-Advanced-AI-Core-Lab-NeuroLens     "NeuroLens 2"      "Advanced AI Core Lab"       "https://github.com/Kowsya/NeuroLens"      "https://neurolens-pcpbqia5gq-el.a.run.app"
make 04-AI-Engineering-CampusConnect       "CampusConnect"    "AI Engineering"             "https://github.com/Kowsya/CampusConnect"
make 05-LLM-Medical-LLM                    "Medical LLM"      "Large Language Models"      "https://github.com/Kowsya/medical-llm"
make 06-Cloud-AI-Deployment-EcoRoute-AI    "EcoRoute AI"      "Cloud-Based AI Deployment"  "https://github.com/Kowsya/Eco_Route_AI"   "https://ecoroute-ai-483188859649.asia-south1.run.app/"
make 10-Cloud-AI-Deployment-FoodAI         "FoodAI: Food Classification" "Cloud-Based AI Deployment" "https://github.com/Kowsya/Food_classifier" "https://food-classifier-lwh8.onrender.com"
make 11-AI-Engineering-MindfulMinutes      "MindfulMinutes"   "AI Engineering"             "https://github.com/Kowsya/MindFulMinutes" "https://mindfulminutes-6rmm.onrender.com"

echo "3/3 Done. Now replace README.md with the new one, add your report PDFs to the new folders, then:"
echo "  git add -A && git commit -m 'Reorganize portfolio folders' && git push"
