Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026165;
	b=Uf3d6zT/oeR0KXioUqlR37ts/fhtzyDJcVU5RndMfy29XBafpeHy0YLp/Y1ZXoRzjsev
	 IVpypaUNoMXfKdTRzVY1dFGuMssuJ25yNEkALMXHT6l7BByB685GhdGuB8Xk2UY9jydnh
	 t2Mxr5lkKriP1xiM/tSNJYrd6T56nqk+cjTWHOoXh5h1dSlYdoeWx/jhtVOgjVZ0YGwVp
	 LVPsDUqztRD+ZNnjV7Oai006FHnxbtfy0VGgsQQ53j8+AUfPvWb0A1NTKbvxTP/Fjq2gw
	 sbHfyZdQt7i8HMY6uwlke4iUPpEApaYg9knMsPGnKXw+mgEyjiqRtRTsB0VnZATEQWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2k+jPPjlyIHHKSIEMgU+p9hVhedozMFWobzF4BcyMDQ=;
	b=gwoAbpbTeg2UIGnAzS+zsujDS97tZz2QDktXvUwTJEtFimaDvUxoZJagpaxghGhpl/W4
	 vlMbPYF7GOQt4NPJvCLLhIs4AJBvYzoOQRDfpYScFGb5BSFsudZnhcYiP1gdWghgbH/80
	 XfkQig5UmqVSv84Q0uCWxuia4ykpgrkDZad9vgtR2KMUm5BzUhJwsVS3WJGfAiS8lpA5Y
	 5W8i5GeI/xRnSRIVh0XcSkkIrOebw9F6nQoCZvX+zmrvcvyk3M+0L3b+GelG0p109tzUZ
	 nlWoF2VDSrz0BOsr8wejDT80ddx2Nu6DBa4WSfM0fwgZ+k8zfOrUzq+EUJvDk5u3/wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUiaN+OD;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA1E606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 11:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA1E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUiaN+OD
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so795776a12.0
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:42:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026164; x=1798630964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2k+jPPjlyIHHKSIEMgU+p9hVhedozMFWobzF4BcyMDQ=;
        b=xUiaN+ODmOxOlgPRTpkAEy0jqAbE5NEqU+j1i05tmc15RyR9KbVX8wr6Xq0LTouFoM
         4pevm0CoqGoCxtrVbR6hzikkgni/ig9FZ7+b70rvthyLAMhq4QmnFMIAHS44Hv5q0aHG
         DVSRp0KwCVy7BNKF/7GFj/5VsIyWjKCNOPNFtr0p/8hmkkDEirSpaVsRU4mJWL+bA5We
         30eA1fEyOndZbbk5HDg95mzUcctlK67LGQERqCNXCDsTeHndTUCtJ5HpJUuyxnMaoW91
         4lKC5c11eYTUzAYvSAHUhE7EYLE3/Pnl94Ciq+9Pzu6Ng17jHrhp0pwhcsjfDkD/BkzG
         8nNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026164; x=1798630964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2k+jPPjlyIHHKSIEMgU+p9hVhedozMFWobzF4BcyMDQ=;
        b=EqBEuf3fGGK0nlFTcFCo7H1OJROIp8CEi/RBDSIe0ZCXEqK5t+LCa2rBht7DR824sG
         +mV23qP2VZ9WILoH3erqgB/XSAwsGZuFmw+67GOTD5MFgGqwo5CWhOa+07TWkGpPwLeZ
         2vuGznk5ROKftO5GKAvrEwaLwGpSIC5UZoDXHRSGmyWhvRK6daiTU/hvJi7Nkg0hkIWj
         iO8vmYdWr5ohGbUIBU/zPyvKLhfCwzDAK849bTv8KR2pjtqMRzyfs4uiOwQt+s8AIOiy
         pM799QQNmOl71CB1M+Z22g9kYCm1ZUsPV5Tjh1BfNDzYkcz3ggoPsi+vGem/ih2Bogcc
         EYQg==
X-Forwarded-Encrypted: i=1; AL+hErFLAEAQ04P6jv3ktYdS4NDP+MvmFfr4VqieGqmSTRfUsXW6UhdbgODbzipb4FzDMuDfokX6Xiyxv3lMunEuG0A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFN1Za5A9KJuoeKc6YN4B+wJPycLvDMAJpUc9TayUPbp6oUPdO7
	KZHgpEz1LTEFVBrWs2zlxStvKAgZqT8JP6zLqlcblOHCuHORDgi9+b1E
X-Gm-Gg: AZFdTZdSZIq4E7fC1TA/NrT453eakb0XXvzamdwHzq4i+lynFqbwzwdjsKHvwR6Zhpn
	acUZazU5KeUGkYJv7Gqm8UD+1LDVp/HWQ0gwcN6ZVYXMFZY+3mICxlHIpWLJoP7laopjyvd1YGE
	DgCzls1Zfu0cNyUB7NhIP/IsJ3N6BNcKXlDy+H+H7oOapS1YwuZvIYhu5f2YkuOTiYjM6A+u9pe
	sDSoSgH+CHrK9waP4Ff7JHdfY+yeFusO22mwG99wAUe2Y/sWK0srYpkUdC1ookNLphkCTtMY2Q6
	/9f1ke1z0aVZobv++3jMm13l8uHAML42qsWlx5gJn61tbtIYKo8OOruV3CZV+DoNpUp1MqgzIu/
	tNTp3P1KrjeshimtFrQnY//siolSPzd3S2xl324VVB9Eq0k5HeWMOYQmUTm+E9Ay/u9IT64kr5F
	RFjAejmhaCuiClA5Zcvlew04OBSK9ctrsXyJak4jOnivV77LetG0Q8hMYtt73sOTc2JxmbOnkam
	Vrpp6zevzUZxnpLryG7uXzmmdEaijkbeqpNlNxvX/7P1Wi/AZpQjukYo7IF0uaBjXTSXhLvJFNR
	Na1ABpVcabSaGIPExgSg15wIGf9MkcbFvxQTrrkTly+AeE4O2qvvRGSzSc0L6b4f8h3kono6/CV
	0
X-Received: by 2002:a17:90b:2ed0:b0:3b9:be4d:1113 with SMTP id 98e67ed59e1d1-3bbbb486bf5mr3808531a91.12.1798026163596;
        Wed, 23 Dec 2026 03:42:43 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm20172254a91.10.2026.12.23.03.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:42:43 -0800 (PST)
From: Haowen Deng <denghaowen59@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 2/2] selftests/bpf: Test clearing a program log buffer after object load
Date: Wed, 23 Dec 2026 19:42:10 +0800
Message-ID: <20261223114210.675-3-denghaowen59@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
In-Reply-To: <20261223114210.675-1-denghaowen59@gmail.com>
References: <20261223114210.675-1-denghaowen59@gmail.com>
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

Load only good_prog from the log_buf skeleton so the object loads
successfully. Clear its per-program buffer and verify that the getter
returns NULL and a size of zero. Check that installing a buffer again
still fails with -EBUSY.

Codex assisted with writing and running the regression test.

Signed-off-by: Haowen Deng <denghaowen59@gmail.com>
---
 .../selftests/bpf/prog_tests/log_buf.c        | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/log_buf.c b/tools/testing/selftests/bpf/prog_tests/log_buf.c
index 4f821fdc4..d257bf8a4 100644
--- a/tools/testing/selftests/bpf/prog_tests/log_buf.c
+++ b/tools/testing/selftests/bpf/prog_tests/log_buf.c
@@ -142,6 +142,37 @@ static void obj_load_log_buf(void)
 	libbpf_set_print(old_print_cb);
 }
 
+static void clear_prog_log_buf(void)
+{
+	struct test_log_buf *skel;
+	struct bpf_program *prog;
+	char buf[4096];
+	size_t size;
+	int err;
+
+	skel = test_log_buf__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	prog = skel->progs.good_prog;
+	bpf_program__set_autoload(skel->progs.bad_prog, false);
+	err = bpf_program__set_log_buf(prog, buf, sizeof(buf));
+	if (!ASSERT_OK(err, "set_log_buf"))
+		goto cleanup;
+	if (!ASSERT_OK(test_log_buf__load(skel), "skel_load"))
+		goto cleanup;
+
+	err = bpf_program__set_log_buf(prog, NULL, 0);
+	ASSERT_OK(err, "clear_log_buf");
+	ASSERT_NULL(bpf_program__log_buf(prog, &size), "log_buf");
+	ASSERT_EQ(size, 0, "log_size");
+
+	err = bpf_program__set_log_buf(prog, buf, sizeof(buf));
+	ASSERT_EQ(err, -EBUSY, "reset_log_buf");
+cleanup:
+	test_log_buf__destroy(skel);
+}
+
 static void bpf_prog_load_log_buf(void)
 {
 	const struct bpf_insn good_prog_insns[] = {
@@ -271,6 +302,8 @@ void test_log_buf(void)
 {
 	if (test__start_subtest("obj_load_log_buf"))
 		obj_load_log_buf();
+	if (test__start_subtest("clear_prog_log_buf"))
+		clear_prog_log_buf();
 	if (test__start_subtest("bpf_prog_load_log_buf"))
 		bpf_prog_load_log_buf();
 	if (test__start_subtest("bpf_btf_load_log_buf"))
