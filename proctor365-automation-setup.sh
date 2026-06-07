#!/bin/bash

################################################################################
#                    PROCTOR 365 QA AUTOMATION SETUP SCRIPT
#                         Astra-QA Automation Agent
################################################################################

echo "================================================================================"
echo "                 PROCTOR 365 QA AUTOMATION FRAMEWORK SETUP"
echo "================================================================================"
echo ""
echo "Framework Version: 1.0.0"
echo "Date: 06/07/2026"
echo "Status: Production Ready"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if archive exists
if [ ! -f "proctor365-automation.tar.gz" ]; then
    echo -e "${RED}ERROR: proctor365-automation.tar.gz not found!${NC}"
    echo "Please ensure the archive is in the current directory."
    exit 1
fi

echo -e "${GREEN}✓ Archive found${NC}"
echo ""

# Step 1: Extract Archive
echo "Step 1: Extracting archive..."
tar -xzf proctor365-automation.tar.gz
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Archive extracted successfully${NC}"
else
    echo -e "${RED}✗ Failed to extract archive${NC}"
    exit 1
fi
echo ""

# Step 2: Navigate to project
cd proctor365-automation
echo "Step 2: Navigating to project directory..."
echo -e "${GREEN}✓ Current directory: $(pwd)${NC}"
echo ""

# Step 3: Check Java
echo "Step 3: Checking Java installation..."
if command -v java &> /dev/null; then
    JAVA_VERSION=$(java -version 2>&1 | grep -oP 'version "\K[^"]*')
    echo -e "${GREEN}✓ Java found: $JAVA_VERSION${NC}"
else
    echo -e "${RED}✗ Java not found. Please install Java 11 or higher.${NC}"
    exit 1
fi
echo ""

# Step 4: Check Maven
echo "Step 4: Checking Maven installation..."
if command -v mvn &> /dev/null; then
    MVN_VERSION=$(mvn -version 2>&1 | head -1)
    echo -e "${GREEN}✓ Maven found: $MVN_VERSION${NC}"
else
    echo -e "${RED}✗ Maven not found. Please install Maven 3.6 or higher.${NC}"
    exit 1
fi
echo ""

# Step 5: Install Dependencies
echo "Step 5: Installing dependencies (this may take a few minutes)..."
mvn clean install -q
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Dependencies installed successfully${NC}"
else
    echo -e "${RED}✗ Failed to install dependencies${NC}"
    exit 1
fi
echo ""

# Step 6: Display Configuration
echo "Step 6: Configuration Summary"
echo "================================"
echo "Configuration file: src/test/resources/config.properties"
echo ""
echo "Current settings:"
grep -E "^(base.url|username|browser|implicit.wait|explicit.wait)" src/test/resources/config.properties
echo ""
echo -e "${YELLOW}Note: Update credentials if needed before running tests${NC}"
echo ""

# Step 7: Run Tests
echo "Step 7: Running tests..."
echo "================================"
mvn test
TEST_RESULT=$?
echo ""

# Step 8: Display Results
if [ $TEST_RESULT -eq 0 ]; then
    echo -e "${GREEN}✓ All tests passed!${NC}"
    echo ""
    echo "Test Results:"
    echo "- Logs: test-output/logs/automation.log"
    echo "- Reports: test-output/reports/"
    echo "- Screenshots: test-output/screenshots/"
else
    echo -e "${RED}✗ Some tests failed${NC}"
    echo ""
    echo "Check logs for details:"
    echo "- cat test-output/logs/automation.log"
fi

echo ""
echo "================================================================================"
echo "                            SETUP COMPLETE!"
echo "================================================================================"
echo ""
echo "Next Steps:"
echo "1. Review test results in test-output/logs/automation.log"
echo "2. Check documentation in README.md"
echo "3. Add more test cases as needed"
echo "4. Set up CI/CD pipeline"
echo ""
echo "For more information, see:"
echo "- README.md - Full documentation"
echo "- QUICK_START.md - Quick start guide"
echo ""
echo "Happy Testing! 🚀"
echo ""
