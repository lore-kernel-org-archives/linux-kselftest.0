Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189774;
	b=RkooJFYGZIm3DYb2aMnHKqKn06rgyAKctTpC+UNrTs5MxHWx/7CfMvmwsjj+iZY4DIH/
	 8E5Wfw+8flKIMJ4jpG94taJzPiruFQpL1Zdoj7/j6nzwo2FRmNnJHKZcS7iKXh8gInBxp
	 cmp5j2ZlC/4t5/tSQRxcsHLWpsoAT7/I7/HXQy49T5jum8zxsbOi3EuqycRc3uJzk08VA
	 Vv8ek2ebz+SiXT8lcma5YgXOuIcI7R6fnrGlCSQM4l+P8KLujd6xw6IBRHld75mVQWGPs
	 CIq08tRCJFe6ULZ6/lAYIG8AXj2vWYurnPsyWeCi3M8cAEUnoaeqoWmINTCZ7sb4BAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189774;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=adT38MLNmcNj9PwZrdfDS+vuReQU3AxatGhp4UsKcUM=;
	b=CfB0+FghEXrY3d8nF8WUyzwlzLyMvYHoQODynx12ERPuvfpX9BX14+1MpOyeovfs2+hx
	 iyuNKMhn496ZDGW6AzxxISpXPNr2uxYEBQF61FEYaFsfOnXsz0RVPfntA/5E/ytB6BLpz
	 KfLMM9b0xA3bDTq/ylzn0pfU8qfVBmTCedKfRsJgq7VAb8DREnROQ0SFIcx+6UbxIEIp5
	 el15VzL/mhHztS0KfvphwMSH2q7dXionZOQkzLo0Oi4ftLdzn+zSA3ZUtSh3v+ytzOJ2Q
	 vf5vbYhxuffASYa2YxqpDPJaaX/sBUWEL7kDIRwZQ1T3mo5X1ab38ph6x0TeSEJbKrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C36606A31A;
	Fri, 25 Dec 2026 09:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63C36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: e1302894004211f29a56ed5b684f684d-20261225
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:10477075-83ab-493b-b0fb-31e95d353dd9,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:7db8b62,CLOUDID:016b162ba35fa381c7756a414d09e7d6,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e1302894004211f29a56ed5b684f684d-20261225
X-User: lilinmao@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <lilinmao@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1741714503; Fri, 25 Dec 2026 17:09:24 +0800
From: Linmao Li <lilinmao@kylinos.cn>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Chris Hyser <chris.hyser@oracle.com>,
	Fernand Sieber <sieberf@amazon.com>,
	Ibrahim Elshahed <lshahed@amazon.de>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linmao Li <lilinmao@kylinos.cn>
Subject: [PATCH] selftests/sched: Fix install with a separate output directory
Date: Fri, 25 Dec 2026 17:09:20 +0800
Message-Id: <20261225090920.1873294-1-lilinmao@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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

cs_prctl_test and cs_dl_server_test are compiled programs, but they are
listed in TEST_PROGS, which lib.mk installs from the source directory.
TEST_GEN_FILES builds them in the output directory instead, so the
install rule does not find them when the two directories differ. With a
clean source tree,

  make -C tools/testing/selftests O=/tmp/kselftest TARGETS=sched \
       INSTALL_PATH=/tmp/kselftest-install install

builds all the tests and then fails with rsync error 23. Building in the
source tree hides the problem because both directories are the same.

List both programs in TEST_GEN_PROGS, next to cs_forceidle_test, so that
lib.mk builds, runs and installs them from the output directory. The
order in which the tests run does not change.

Fixes: 9f2699007493 ("kselftest: Add test for core sched prctl interface")
Fixes: 6d6fca38f51f ("selftests/sched: Add a core-sched forced-idle DL server test")
Signed-off-by: Linmao Li <lilinmao@kylinos.cn>
---
 tools/testing/selftests/sched/Makefile | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/tools/testing/selftests/sched/Makefile b/tools/testing/selftests/sched/Makefile
index 7d3e9cce1e03..8651e6fc91aa 100644
--- a/tools/testing/selftests/sched/Makefile
+++ b/tools/testing/selftests/sched/Makefile
@@ -8,8 +8,6 @@ CFLAGS += -O2 -Wall -g -I./ $(KHDR_INCLUDES) -Wl,-rpath=./ \
 	  $(CLANG_FLAGS)
 LDLIBS += -lpthread
 
-TEST_GEN_FILES := cs_prctl_test cs_dl_server_test
-TEST_PROGS := cs_prctl_test cs_dl_server_test
-TEST_GEN_PROGS := cs_forceidle_test
+TEST_GEN_PROGS := cs_forceidle_test cs_prctl_test cs_dl_server_test
 
 include ../lib.mk

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.25.1

