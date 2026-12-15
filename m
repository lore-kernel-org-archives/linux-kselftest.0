Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343095;
	b=VuKKUrEAOVw8dyTAz+KUXZCzl3pfIoam1IHdram8fWVAu8rx6xyaolro1ce8caxKJj/E
	 ZAG7wq/DG8GmIIC1acoAaWYJejFTxDGZqaqOfd4Y0Lilh5Z0dtJVM6GGYt9TuK9FXweTi
	 yw9bYusF2JxtPpzYbcujL8YKbtaHWCcJTjScErgynWvt2phR2U33HpwbbNjsquHP08F8T
	 2OEw/PGGTx5FAGDVDQjjjffNDc5zwynLdFL+OUe7o2shpCZv1k5XbLTt159PKnSYENesX
	 wl/Ni/667kGFy2dgmLweCrstsIAzlPYmk620OH6hlC8xf6H5mgMmSwnPIWTXIgkSMGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343095;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=0lXMSmHwU4aajA+eaUCghNGup8inLPz7tN173ufaLL4=;
	b=zjlZId0VKa6zvsdiR0M6pvyljGh3OMtlrbZ1kGDKl3Nnvphpaef62fQtpE1JsAjmvRHL
	 vre8p5W929SuwN7zS1+W5T8C6WO4+xvwuSlo69dnCwhU8fSYR69XjedAyH5K6/3dkPrwn
	 7Hbx39ndI0B2XNZHAaJwGyP8S6pNNXJ4kd+mkHnouUyddVwgFBrfjv/js64oOvzWnrTLq
	 KRA6TADR2/xTPQkDR3vZCvWb1Y3jZ47uT9G3RBL/o333RWdLSJLwtvgIVPMM1TVkYtIOn
	 /1L9XACNm4umUuhi/rOIq/6Lho1ob0bcznhAykLdSRCVuYq+XyO+xWsB9rX2v+JDjUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QTTlZz0U;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC4B606A322
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 13:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC4B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QTTlZz0U
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D0131C08CBD;
	Tue, 15 Dec 2026 13:58:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2576C60080;
	Tue, 15 Dec 2026 13:58:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 95B0C103C1BF7;
	Tue, 15 Dec 2026 14:58:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797343090; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=0lXMSmHwU4aajA+eaUCghNGup8inLPz7tN173ufaLL4=;
	b=QTTlZz0UMapWYRm3otGY7LKDPtMec+LUPCwnNQtp1HT1gefccw5ZuzOKBEUfjixphc76jb
	4yUM0r3KLzFO1Qptek2yUHR2jEFuiQyx5gonjV1heBe/Sp3h8e5z9N/l7/7lht0W9gOB4F
	ju2cX6D0rpxK2tKXOM0QJZJDfIIepShMdp/iseVrHSiPtbAXU15hdw5qWNaVuiqE5HKsfj
	Dar+6ECz3rfTN+2J6iIBTsviLdhpKtTR/BzQg4VhnociaLwO7AvwxtYdJeuYtsDWSbyuAa
	YE3u1pC8taFsVIrc8G/MgfdSGjEuYfu+GwRkWXufddVDQR8UOY43ZP4LqJQH1Q==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Tue, 15 Dec 2026 14:57:54 +0100
Subject: [PATCH bpf-next 2/6] selftests/bpf: Rename pe_preserve_elems test
 to perf_event_helpers
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-clean_bpf_samples-v1-2-2095cdeda6a4@bootlin.com>
References: <20261215-clean_bpf_samples-v1-0-2095cdeda6a4@bootlin.com>
In-Reply-To: <20261215-clean_bpf_samples-v1-0-2095cdeda6a4@bootlin.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 "Daniel T. Lee" <danieltimlee@gmail.com>, Shuah Khan <shuah@kernel.org>
Cc: ebpf@linuxfoundation.org, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The pe_preserve_elems test file started as a test for BPF_F_PRESERVE_ELEMS
on perf event arrays. Some bpf-helpers related to perf events could be
tested in this file as well.

Rename the test file, its BPF program file and the test entry point to
perf_event_helpers so it can receive more perf event subtests.

No functional change.

Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
 .../prog_tests/{pe_preserve_elems.c => perf_event_helpers.c}   | 10 +++++-----
 .../{test_pe_preserve_elems.c => test_perf_event_helpers.c}    |  0
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/pe_preserve_elems.c b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
similarity index 89%
rename from tools/testing/selftests/bpf/prog_tests/pe_preserve_elems.c
rename to tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
index 673d38395253..9721f5bbd37a 100644
--- a/tools/testing/selftests/bpf/prog_tests/pe_preserve_elems.c
+++ b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
@@ -2,7 +2,7 @@
 /* Copyright (c) 2019 Facebook */
 #include <test_progs.h>
 #include <linux/bpf.h>
-#include "test_pe_preserve_elems.skel.h"
+#include "test_perf_event_helpers.skel.h"
 
 static int duration;
 
@@ -51,16 +51,16 @@ static void test_one_map(struct bpf_map *map, struct bpf_program *prog,
 	}
 }
 
-void test_pe_preserve_elems(void)
+void test_perf_event_helpers(void)
 {
-	struct test_pe_preserve_elems *skel;
+	struct test_perf_event_helpers *skel;
 
-	skel = test_pe_preserve_elems__open_and_load();
+	skel = test_perf_event_helpers__open_and_load();
 	if (CHECK(!skel, "skel_open", "failed to open skeleton\n"))
 		return;
 
 	test_one_map(skel->maps.array_1, skel->progs.read_array_1, false);
 	test_one_map(skel->maps.array_2, skel->progs.read_array_2, true);
 
-	test_pe_preserve_elems__destroy(skel);
+	test_perf_event_helpers__destroy(skel);
 }
diff --git a/tools/testing/selftests/bpf/progs/test_pe_preserve_elems.c b/tools/testing/selftests/bpf/progs/test_perf_event_helpers.c
similarity index 100%
rename from tools/testing/selftests/bpf/progs/test_pe_preserve_elems.c
rename to tools/testing/selftests/bpf/progs/test_perf_event_helpers.c

-- 
2.56.1

