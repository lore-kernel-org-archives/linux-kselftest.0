Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523056;
	b=HQ974B/3Df9Dtkv+aTSUDuBbDUuWTCyPoFOW9g1zkgOVqQPdINvcBQ9J6Qf+1eG7iOPY
	 m3mKqmwjAB/uQYl48oIPw49P8bQnago6d6TPZbI7sZ66ndMrpjvTmeyolNWNc4sP9h1sT
	 hXhGmDXO6feks++UkqKRg7/fxUOFDIKbH8DSfckeeh/Ia9TsSA6jqpcCl4+4gVMNkG4uY
	 CpIFFxWrddiJyF6tHn0O6dhkTfDns69ATaWePRHLrevo1x6uucxTg57O0obz4dROsUcUt
	 wWR0WyNVKoDrzc/oEJ/aDikxp7vEyW1jA3oePQOcKudH+p6Mzj3WAfK7UyHhY6XJ33A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523056;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=bWYNUXplU4Ljl4kVoRZa6jRSgkucBtm+6F7s6qoGXWM=;
	b=3UneqpiSReL7E9Tg9sBhU0tsuCthzboa/l188A1ziDzhYzKKlUtzNrdGUE130/B0/gEG
	 QbjRUYSAifxiV/E6MweMYvjeF2qm9B28LZ85VtM8Cnjp92YC6ULFLACKcgWD3OIBZqLLo
	 rahJ0/HI6hvPUYVEy9chgGsEhGoLZN7HtOww0frTdH4ZuT9q34fn0CiBXEoAJEP0ZxKZm
	 JfV3jK6dp0yFXjNN0fjPyQH6NVYkkz2N3VBf9qa8vvRsKS00ZcV6bVqOhkS8q5J66VTvj
	 rxtUy4LG2M+HaxYP3Jtgh+Pqe1ENvRMIY+0kDikIRD76FHSEEsKMkXsD78T4YhJFEyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vrJr9+6z;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E6C606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 15:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E6C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vrJr9+6z
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 0AAD51A1B02;
	Thu, 17 Dec 2026 15:57:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D537E60439;
	Thu, 17 Dec 2026 15:57:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6A3D4103C19DD;
	Thu, 17 Dec 2026 16:57:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797523053; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=bWYNUXplU4Ljl4kVoRZa6jRSgkucBtm+6F7s6qoGXWM=;
	b=vrJr9+6zxSIK7fgAV1m6zGjs0M1ggdftJdEqkPK5ZZbVO9m2hvOHWbqa71PbSaaEL7AsZP
	4TzdBMV6tjgwAma62LR3dMkhogQPn6OsazWotJE3PF9ofwPy7HgunS/vdtgT/Mp7h4Ecbb
	Pth/1wkDx6tcGDiq5zx2Mi1n/0y80mTI3PFTGQxJ+2wZtIgFbkf7kNkD1ZCyxSFMTL7dRF
	9qPSDP2+dEq30Pyypxit36hEwb0pSCoBeQNjffAlg56rF3jFvSvj/smGONchjpqpUM00Zk
	VKkLoqT8016yLGJlaWPk5HMpI6C8SeIOlM03DEWl6mMKH2+zGJ50bH9NLucXMg==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Thu, 17 Dec 2026 16:57:07 +0100
Subject: [PATCH bpf-next v2 3/3] selftests/bpf: drop duplicate close in
 perf_event_helpers test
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
Message-Id: <20261217-perf_event_helpers_testing_improvements-v2-3-01a32e058bfa@bootlin.com>
References: <20261217-perf_event_helpers_testing_improvements-v2-0-01a32e058bfa@bootlin.com>
In-Reply-To: <20261217-perf_event_helpers_testing_improvements-v2-0-01a32e058bfa@bootlin.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>
Cc: ebpf@linuxfoundation.org, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, 
 =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The file descriptor passed to bpf_program__attach_perf_event is
automatically closed by bpf_link__destroy, so there's no need to
explicitly close it afterward.

Drop the duplicate close. While at it, move the bpf_link__destroy before
the corresponding asserts, to make sure to have performed all the needed
cleanup before testing that the program has been executed correctly.

Fixes: b6ccf2c4f361 ("selftests/bpf: Add tests for other bpf_perf_ helpers")
Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
 tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
index d1c45c13aef6..9d8d0a5e2d1a 100644
--- a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
+++ b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
@@ -94,13 +94,12 @@ static void test_prog_read_value(struct test_perf_event_helpers *skel)
 	for (i = 0; i < 10000 && !*(volatile int *)&skel->bss->run_cnt; ++i)
 		usleep(100);
 
+	bpf_link__destroy(link);
+
 	ASSERT_OK(skel->data->read_prog_value_ret, "bpf_perf_prog_read_value");
 	ASSERT_GT(skel->bss->read_prog_value_counter, 0, "read_prog_value_counter");
 	ASSERT_GT(skel->bss->read_prog_value_enabled, 0, "read_prog_value_enabled");
 	ASSERT_GT(skel->bss->read_prog_value_running, 0, "read_prog_value_running");
-
-	bpf_link__destroy(link);
-	close(pfd);
 }
 
 void test_perf_event_helpers(void)

-- 
2.56.1

