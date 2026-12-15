Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361919;
	b=o7OkTZNr+5VXVNYjD1WFRyNbh5omuQeKrFb5JwfwNIcGHv9J930l249Qv06YUDTymXf5
	 DX91DcdNPDEsshE9rfAT0lwCxCq50RyrKJTzXj1XgpJJc995+RG3CjGi/TR2M4pny4Cn+
	 3NXnSnTxi6TvfhT8pGBzyg7MNlXQ9MGHuLbIXnVB8ztsgHDf/CPU6njUEptFYsSXEsDUQ
	 w4g4KgQWH86xpPmGneBoEOwbs04HzTWMlm/3zrG9HRRS04Ah1Db4mDAM8P5ec2xYovZco
	 gcGsvuztvbPWLyfFalkyVUWNoshpI7zAfXVsXt+XVcNJSqcv9OK2op/YxFauGREOQMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361919;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=tDa1Sbfh6wTJO55Jw9JU7D5DdZAKjZ0rXUxC3LGzldY=;
	b=v6k+p/+q8411PjHRR542k3Rd8j+X9yfVSi+xdrNT1D94iutaAm61KnZ8QNaUl5L/FgGC
	 LC0JYhZc0U0FPZDmEPCZOJ/VEaK1cNjtIIb7L/Nbk2Enb7jHscbqxVlAuS9rC5+p0SH4p
	 9lywqyKQBlNNwWu8u6JJLmzgyPKg5HVW2OahycnvXO6q0DTjepvqDvT/fYkNamfQx6g1u
	 WCHgjkSJ+DB8aoznmY/hvx+szj3im2/YjkjYAPGTnMy3tjxHaXDdrOLiOZ+Q4P8o4iZjz
	 J8D6z0zCQoxN8zJfyrLNDWpJGfslEozzUxR1TQV2ChNrEKMwmxxZRgJFmWjQpVpSaAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="cIOkFzo/";
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB10606A31D;
	Tue, 15 Dec 2026 19:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAB10606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=cIOkFzo/
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFHmmGN2277399;
	Tue, 15 Dec 2026 11:11:51 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=tDa1Sbfh6
	wTJO55Jw9JU7D5DdZAKjZ0rXUxC3LGzldY=; b=cIOkFzo/VaMUznqzb4s1zpKRv
	IqxE7WRHORPMNuTrRtE9afxUKIVu45w8pVoE0IgilXYXQiCEGUTPXjqVEqNv5h83
	TMVdQEl/W87HOyIrziY4Vi+8mV58z+B9WpbkJBkS900gxi+yvGoj4zHm94o4uQuh
	Ia7647xbgXy6rM+jvV2I+iaQyOBi4ddROtgpiyeeNAS5F8DWgimih5cySy36QfVo
	MjwSg/PrSzKPouwbgRKnC15gonoAEykw7dPhprzA2zGc/L8IIU0tWUEoRgnY/9nj
	UZslAT2zppj3jiiEtOs6tJtGi2PhcPikseUWsWqfE06MPZniz5KWeyYrVSZ4Q==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jka9fgmw8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Tue, 15 Dec 2026 11:11:51 -0800 (PST)
Received: from localhost (2620:10d:c0a8:fe::f072) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Tue, 15 Dec
 2026 19:11:50 +0000
From: Todd Freed <toddfreed@meta.com>
To: <netdev@vger.kernel.org>
CC: "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim
	<jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Paolo Abeni
	<pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>, Shuah Khan
	<shuah@kernel.org>,
        Simon Horman <horms@kernel.org>, <linux-kselftest@vger.kernel.org>
Subject: [PATCH net-next] selftests: tc-testing: run dependsOn probes in the base netns
Date: Tue, 15 Dec 2026 11:11:46 -0800
Message-ID: <20261215191146.970734-1-toddfreed@meta.com>
X-Mailer: git-send-email 2.53.1
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Proofpoint-ORIG-GUID: 1b19GijeqbTqb62Y3v1v2NhTLHZHcUgT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NiBTYWx0ZWRfX3Xo6XdKNk8ei
 APzQoQ3K3x/BuQsgGutvUAuu/g87hSvOAvhQGqwuI3aFq1E/dWBOgNoZsl+AYOdAbCzVj0MDlgH
 mliZ+hEiYHldH2Hn8GHCmhvyVKIxbhY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NiBTYWx0ZWRfX3AYOcBZRk+ZB
 w/Lpgb1KHecrgtN+yc5Q/ydlKKaiZPF5m/NnZQsJhvmFd0kXl8Rn/15KCXnh0GSX+RA7CuFQ9eP
 r/QyfeDDNtcTOYKOk/2H421HeXjhzypjjNLKknQKxdRTcozqEGhdIYPssneKxayX5W0g25yIrv6
 Fclp56eKFwfazpX9OMZPCheq+LD4a5sm36ZTnCZUCK9bNIgRUtQ7We6UDGrUsNbY+mFQq2vlIy7
 S/QWK+CPeR7UkUcefTHOpAoyj4zD2rcB0Cggvdiwr5/xCwrQsRTbpilGFR+E4WmVNZpYgvlg/Sr
 UmiiVL1EURj6jLyxYNwOa5bMEmE3j/1G6HIK5DF3Of0RMpgkPa5iH+eXmGaSQf5lHZm8FYSkjZD
 FKFIf09e5Zi6WXHfPlMeoweKEfgnpCyF94wxGUPC6pukV5zINeC/nQJY/Il+RMeVsPCCxc3tdnt
 2sfTmsr3pcxjCrfV8SA==
X-Authority-Analysis: v=2.4 cv=XvNvqlF9 c=1 sm=1 tr=0 ts=6b2190f7 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=jCddH8ec0KUNCymVuxII:22 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8
 a=dBlZVB8w5jiD78eeHMoA:9 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: 1b19GijeqbTqb62Y3v1v2NhTLHZHcUgT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01

A test's dependsOn probe checks whether the test environment, including
the tc executable and kernel being tested, has the necessary support to
carry out the test. If not, the test is skipped (not failed).

Naturally, the dependsOn probe is the first thing run as part of the
test, even before the test netns is created. But the dependsOn probe is
run as an execute stage command, which causes nsPlugin to prefix the
command with "ip netns exec tcut". tcut has not been created yet, so the
probe would fail.

For example, the probe of the mirred blockid tests:

 ip netns exec tcut $TC actions add action mirred help 2>&1 | grep -q blockid

ip netns exec fails because tcut doesn't exist, so grep never sees
"blockid" and the probe fails.

 ip netns exec tcut echo '' | jq

ip netns exec fails, so echo never runs, but jq runs in the base netns,
on empty input, and succeeds. So if the test environment has jq
(likely), this kind of probe passes, and the test is run. Otherwise the
test is skipped.

Run probes in their own stage ("probe"), which nsPlugin doesn't prefix,
so they run in the base netns. Document the stage in the README,
AddingPlugins.txt and TdcPlugin.py, and say in AddingTestCases.txt that
dependsOn runs in the base netns.

With this, the 8 tests which probe tc's help output, the seven mirred
blockid tests (456d, 2358, fdb1, 20cc, e739, 3188, 83cc) and the
tunnel_key nofrag test (6bda), run and pass with net-next and
iproute2-next. The two taprio tests still run and still pass.

Fixes: 98cfbe4234a4 ("selftests/tc-testing: localize test resources")
Signed-off-by: Todd Freed <toddfreed@meta.com>
---

Notes:
    Sending to net-next rather than net because it only changes the tc-testing
    harness and its documentation, and the affected tests start passing rather than
    being skipped.
    
    This was previously posted as patch 11 of the socketless psp series.
    
    v4: https://lore.kernel.org/netdev/20261207224731.1740952-12-toddfreed@meta.com
    
    Useful on it's own so separating out to a standalone patch.

 tools/testing/selftests/tc-testing/README                    | 5 +++++
 tools/testing/selftests/tc-testing/TdcPlugin.py              | 2 ++
 .../selftests/tc-testing/creating-plugins/AddingPlugins.txt  | 2 ++
 .../tc-testing/creating-testcases/AddingTestCases.txt        | 4 +++-
 tools/testing/selftests/tc-testing/tdc.py                    | 2 +-
 5 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/tc-testing/README b/tools/testing/selftests/tc-testing/README
index fc8e858ff119..ddf17c6887c5 100644
--- a/tools/testing/selftests/tc-testing/README
+++ b/tools/testing/selftests/tc-testing/README
@@ -82,6 +82,10 @@ A test case has four stages:
   - verify
   - teardown
 
+Before them, the commands of dependsOn, if any, check that tc and the
+kernel support what the test needs (the probe stage, which plugins see as
+'probe'). They run in the base namespace, not the test's.
+
 The setup and teardown stages can run zero or more commands.  The setup
 stage does some setup if the test needs it.  The teardown stage undoes
 the setup and returns the system to a "neutral" state so any other test
@@ -168,6 +172,7 @@ of the command.
 The stages are identified by the following strings:
 
   - pre  (pre-suite)
+  - probe (dependsOn, before setup)
   - setup
   - command
   - verify
diff --git a/tools/testing/selftests/tc-testing/TdcPlugin.py b/tools/testing/selftests/tc-testing/TdcPlugin.py
index aae85ce4f776..e15237851df3 100644
--- a/tools/testing/selftests/tc-testing/TdcPlugin.py
+++ b/tools/testing/selftests/tc-testing/TdcPlugin.py
@@ -47,6 +47,8 @@ class TdcPlugin:
 
         # if stage == 'pre':
         #     pass
+        # elif stage == 'probe':
+        #     pass
         # elif stage == 'setup':
         #     pass
         # elif stage == 'execute':
diff --git a/tools/testing/selftests/tc-testing/creating-plugins/AddingPlugins.txt b/tools/testing/selftests/tc-testing/creating-plugins/AddingPlugins.txt
index c18f88d09360..4b7d7c04ed78 100644
--- a/tools/testing/selftests/tc-testing/creating-plugins/AddingPlugins.txt
+++ b/tools/testing/selftests/tc-testing/creating-plugins/AddingPlugins.txt
@@ -16,6 +16,7 @@ such as:
 - adding commands to be run before and/or after the execute phase of the test cases
 - ability to alter the command to be run in any phase:
     pre        (the pre-suite stage)
+    probe      (dependsOn, before setup)
     prepare
     execute
     verify
@@ -75,6 +76,7 @@ execution.
 The stages are represented by the following strings:
 
     'pre'
+    'probe'
     'setup'
     'command'
     'verify'
diff --git a/tools/testing/selftests/tc-testing/creating-testcases/AddingTestCases.txt b/tools/testing/selftests/tc-testing/creating-testcases/AddingTestCases.txt
index ff956d8c99c5..c61f2e2020e0 100644
--- a/tools/testing/selftests/tc-testing/creating-testcases/AddingTestCases.txt
+++ b/tools/testing/selftests/tc-testing/creating-testcases/AddingTestCases.txt
@@ -39,7 +39,9 @@ skip:         A completely optional key, if the corresponding value is "yes"
               marked as skipped. This key can be placed anywhere inside the
               test case at the top level.
 dependsOn:    Same as 'skip', but the value is executed as a command. The test
-              is skipped when the command returns non-zero.
+              is skipped when the command returns non-zero. The command runs
+              in the base namespace, before setup, so it can't use the test's
+              devices.
 category:     A list of single-word descriptions covering what the command
               under test is testing. Example: filter, actions, u32, gact, etc.
 setup:        The list of commands required to ensure the command under test
diff --git a/tools/testing/selftests/tc-testing/tdc.py b/tools/testing/selftests/tc-testing/tdc.py
index 511d66c36a2a..541caf984519 100755
--- a/tools/testing/selftests/tc-testing/tdc.py
+++ b/tools/testing/selftests/tc-testing/tdc.py
@@ -399,7 +399,7 @@ def run_one_test(pm, args, index, tidx):
     if 'dependsOn' in tidx:
         if (args.verbose > 0):
             print('probe command for test skip')
-        (p, procout) = exec_cmd(tidx, args, pm, 'execute', tidx['dependsOn'])
+        (p, procout) = exec_cmd(tidx, args, pm, 'probe', tidx['dependsOn'])
         if p:
             if (p.returncode != 0):
                 res = TestResult(tidx['id'], tidx['name'])

base-commit: 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b
-- 
2.53.1-Meta

