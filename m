Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418657;
	b=XdeH8H1NAX1t7pEqB0XtEDhgW7OFf7weXKWhuCHatf0YHkAthQCvCqNqxuf9y6OfgIAE
	 YJOKf08uEGjlkCULTuT4NfamXk80GOunekC/SmWBslRM2tclUJ4/HRkpMGM/jX/FtwuVY
	 w5ghKWYtSc2+NB1+pNta1oVt6uOn8r5g4Lsf/cr8GWv1GLZc4Phx1AyKG7VG/kKzOGDIj
	 k3q4qKYdBSEU2sSMqyj6rn2fX3xLni1AXOJ+bjynlQ0L4t5MVND4i5wvRvGUNKDZBFe1E
	 oO80J+YjREQttNcKzW9/Nn0o22YSXVwmcQgmz8zY930Bjw1J8yNLYZsoKoxFfZGtyMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418657;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=vMNb+D3yMqR2Gi222mCrGcbEF9zIY5HyproldtQp7bM=;
	b=kXZYbmVJYwQv6B3IahKR1201Ym3ivuxVJOt14HT5g+YhI/m8MkxsYAE8UfY1Izs8z4ca
	 1MjNCdooLA38ZkLPhX3MhZOuz0Hhz2NXdR/cgxqyC63ErfESPeMDtD6uq6k2pjGPL76Rc
	 GGw6Kh0y7klMVOqeDpkmgIyHGr6S5aLTr9bOsTnkv67uLjG3y68ul8n1c6aJ1omiIwZEX
	 ulEgAZASVMy+6C2y6mI+2b9hQtzo9DJUM68l8/isgBomKVnY2vohP1nwXeeCDiSOdKPX8
	 w5k6kzDjpdbXSzubOq3UQarUzu8wyLDPTch/36us8mryuSqD7wATnJ0crU8odgPGTjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vPW8Peip;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA71606A321
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 10:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA71606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vPW8Peip
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C6ADD1A1ADD;
	Wed, 16 Dec 2026 10:57:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9A06160887;
	Wed, 16 Dec 2026 10:57:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 432B2103C0FE9;
	Wed, 16 Dec 2026 11:57:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797418653; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=vMNb+D3yMqR2Gi222mCrGcbEF9zIY5HyproldtQp7bM=;
	b=vPW8Peip3rHl0lTuQEESJs35LhK/hyExg7zdctcm2qCkCuoA972VWramwJOk7REQw/YHJV
	2PjV0BTYC17Vj9IRUzDL+T3VbKn0KggXnoJ5BUu/AGCQIUYGSxpp5kM0r9clH/Y20Pq7CW
	lj8JJidblD93tOVpEPIoynd2hHuglXb5FiNQWBspa1VALVzRpmlnSe4HZ8b9RoguKPveKN
	sgjLfryUT7Q9uNS5Gc6ams3Fij8oJyJtYCpStsPlcPUoFS1HGSB8v7s4sPG0DMPrPZMJt8
	lZtDXwnJD6mDaSNjm1LSLWYFN2lFj70yczfBD2EvNWaLJFFBKRQtrgRfWhMrFw==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Wed, 16 Dec 2026 11:57:14 +0100
Subject: [PATCH bpf-next 3/3] selftests/bpf: drop duplicate close in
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
Message-Id: <20261216-perf_event_helpers_testing_improvements-v1-3-d2c45b088d44@bootlin.com>
References: <20261216-perf_event_helpers_testing_improvements-v1-0-d2c45b088d44@bootlin.com>
In-Reply-To: <20261216-perf_event_helpers_testing_improvements-v1-0-d2c45b088d44@bootlin.com>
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
index b8df465f0d87..9b62dda3e09c 100644
--- a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
+++ b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
@@ -94,13 +94,12 @@ static void test_prog_read_value(struct test_perf_event_helpers *skel)
 	for (i = 0; i < 100000000 && !*(volatile int *)&skel->bss->run_cnt; ++i)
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

