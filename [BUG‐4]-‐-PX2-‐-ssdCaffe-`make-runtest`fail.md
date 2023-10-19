```
(...)

[       OK ] CPUBBoxUtilTest.TestMatchBBoxLableAllBipartite (1 ms)
[ RUN      ] CPUBBoxUtilTest.TestGetConfidenceScores
[       OK ] CPUBBoxUtilTest.TestGetConfidenceScores (0 ms)
[ RUN      ] CPUBBoxUtilTest.TestMatchBBoxLableAllPerPredictionEx
[       OK ] CPUBBoxUtilTest.TestMatchBBoxLableAllPerPredictionEx (0 ms)
[ RUN      ] CPUBBoxUtilTest.TestIntersectBBox
[       OK ] CPUBBoxUtilTest.TestIntersectBBox (0 ms)
[ RUN      ] CPUBBoxUtilTest.TestGetLocPredictionsUnShared
[       OK ] CPUBBoxUtilTest.TestGetLocPredictionsUnShared (0 ms)
[ RUN      ] CPUBBoxUtilTest.TestMatchBBoxLableAllPerPrediction
[       OK ] CPUBBoxUtilTest.TestMatchBBoxLableAllPerPrediction (0 ms)
[ RUN      ] CPUBBoxUtilTest.TestOutputBBox
F0209 03:07:51.534565 17816 test_bbox_util.cpp:279] Check failed: out_bbox.xmax() == 50. (50 vs. 50)
*** Check failure stack trace: ***
    @       0x7f7c3c3718  google::LogMessage::Fail()
    @       0x7f7c3c5614  google::LogMessage::SendToLog()
    @       0x7f7c3c3290  google::LogMessage::Flush()
    @       0x7f7c3c5eb4  google::LogMessageFatal::~LogMessageFatal()
    @           0x954dc0  caffe::CPUBBoxUtilTest_TestOutputBBox_Test::TestBody()
    @           0xa1f2f4  testing::internal::HandleExceptionsInMethodIfSupported<>()
    @           0xa1859c  testing::Test::Run()
    @           0xa186d8  testing::TestInfo::Run()
    @           0xa18798  testing::TestCase::Run()
    @           0xa198f8  testing::internal::UnitTestImpl::RunAllTests()
    @           0xa19c0c  testing::UnitTest::Run()
    @           0x530eb8  main
    @       0x7f7b0e58e0  __libc_start_main
Makefile:526: recipe for target 'runtest' failed
make: *** [runtest] Aborted (core dumped)

```
## Fix
 The corrected Makefiles are in `/AD-EYE_Core/Helper_Scripts/DRIVE PX2/installation` . One can copy from there and use them to build SSDCaffe.
