Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527515;
	b=Qw4aNjqULG43TvGReBhJ5PDsQ+zYHZwCDqMpMWcXeN+zF5ovpPaiKxwG32t9dZOT5m+X
	 izWPGZz1K06Df3gWWNYYHtkr0hAtaesGGweUXNerxjfoNpMI8LthZeh7CsbHT4u7KLad8
	 6s/stV2WyHktDFQH/3T44eJrloVe/8cLoB/dqdwGV9+MdVfnOg+e97axlByUltbwK/D7v
	 C+H5U2pw0zFelxo1KnksnyCLv9hyK7VFBcJGnb7UfMpuRScpdYNA5P4xLW3/ahBN90zih
	 xiOhl+4+mKBcusq6huYqwZ9ZYibiWRxAhq7lzTIFkIonqLCzYcC6OS3/ovy7PGtQVMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=VZNP9neEBNVz9Yvb5pteuF5TmtDo/ttpgCKplm3md80=;
	b=wg/E3JC1J454b3BpE2jB6MJNS3jZtpZBm8NJXce3gM+82GBeYn621wUjcL2xxA5ycVEa
	 DXm3XoKRWj7yXUrQfNWLcPwNOshcH5e018KYjWlqiNSeFmTBY2b47pcW4Kp7yDtKdvPsi
	 wAmDOPxo1xdgtSYsqJnd2DTCeTbERS29XB/BMv06BUkn6aws6FlVqgKD90yLTVc0D3E2g
	 bEAO0SGYk6X/jsoFq0MqvrpZ3COZVGIBeBIMpwq+taIOG3jOshY6afhX2fakWHxnET+AD
	 RHpphxaEuv5nBzRqBHm0gBO+aMrUXoXXCxuB1HdudqjdvbP0FOr/VZz4208TtQE9r0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJFQ1pUF;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3481D6073677
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3481D6073677
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJFQ1pUF
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492690dd5daso757432f8f.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527514; x=1798132314; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VZNP9neEBNVz9Yvb5pteuF5TmtDo/ttpgCKplm3md80=;
        b=KJFQ1pUFYU+NsiW4/ZKKNpFkfbtxS2xeO9bSR0TK4HX13hdXjUqP95VTGt1CC1t3fj
         U2FMtV089jeS56npysjc0Xnqqj19mGUDXg2HIVfq6hN7NzDCW7XzA/yCOKjSvBnIYlAp
         29jxoJbaPmAdZ89VorUMLlPiQVFclXFbaXjNAFF/BxNJ6kVRb+RgCUjDLULle38zfSda
         ZooTGjDOmpyche86HFuWSbvPqDM0W5XAljyc7isZiykyGjhVClEvXWlKC4iHcvPjvDsn
         19dn2sgDSbUn1IlC+3YmQkVA999yF7UTZ0TrX/LNE7uzei/WBUnoDTJTMaCmi1bVGkkl
         J8Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527514; x=1798132314;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VZNP9neEBNVz9Yvb5pteuF5TmtDo/ttpgCKplm3md80=;
        b=JGMF2Fdwe0cJsWYgU/xU5CugAyotk3Y7fCC3rVV0wmAx2+fJQQox78P8A7xn4eMfFk
         d0DvzJmDDq26HAy/yDrESb7pgFJEnt6uHuNWmiyQ7Sgux+WtlvstHDoBmrFMBpm4GBDs
         09DrV5tm/i0P7UgUTSkyLEGfb6X9Zc3JEmLie5azzSh9jyFUiFOoZAZmJP9Z4aU6H8ox
         KTz1uhN8FzI/Ov4PYmR6fKj1a7cCnX+o4UYhp4BpMKSK447YBhPxxpzWgR/zcACcE+Mt
         GKqIfwAcotlXhOgX8iExkqjixzIyTO+dRBroNwaVvulj8ID7pep37gfLydtKeQ729hzc
         KgrQ==
X-Forwarded-Encrypted: i=1; AL+hErFjF2wsjSPYCvFGiTip74h5mPt2Skrft1Tb/ctHwG6nLPm2DFn4oEf0aG9T7PkTRS+9ChCCmyxB+sKdfpG7Rbs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZF9jeF2Qtc/ORDFfLo8pRAUVaYFS4JESE5nGVG6L469eZBdkL
	wqIktecQIvkHVzqD8VUTlc300Td3VYP5VPu9Z+WDWxAZzQ7OcxS6e3O0
X-Gm-Gg: AZFdTZc6IJ2lVOXlwoaIe0n4wKAswMmkE5xzQ56QdNH4jokOpIWK3EKW/7Iw2hv+39G
	/b7YItzPy6Mwb18g6XesOP4S45P0wYKXSlSA0Mfnw2gxUxX3mBDQRTkAHaZlBQ3KvHlI88hwYZN
	smARNilG4d+2LZIRNk1J5mSHj3n2+tkhtqAyHn2VnPmo26AS/jtRisEo9xbyZk5yv922eXLb6tc
	qHuXEU9DXjyTeFNoJMuP873H3oILTvJo6PEABt3Fru9H01yxvWM4txwd2MGsE3653tpwWoYtTBk
	hdXByGxkQpLD5VSxQ/cfrDUGom6lIUXtWkgBHa4BApZmCJ2WkhzIAF+1MlpsYdKp6o2/6IqcPxh
	7LK4gl/C6OBwEyLTKE6ToVgkgFlJuIbmRPJ8MmT4AlVu4NCV9F6NdO8wJRyoXWg14YL5p86cXlo
	ezQbSIK1tFDwcvmIGbWw00Vkwg0qZe7Mnnf4hVK9VSF6acykk/6qlyqli4lK2K8c0bWZqHfrpTt
	WI2GhJWwzTuXGnqFvpP6mszdMygcxm6WiAIANc+bhTM2AgMSzZxE320ErL1gb26VYR2DkweJvlD
	5FgELNTIXUGWGWRqAbA1XXFrZNU21hEXvcfnV+qWrCklaVD7QXL3ZC2BN6ITb+Q6rGWUahUy8fg
	=
X-Received: by 2002:a05:6000:1ac6:b0:4a7:1fca:e52e with SMTP id ffacd0b85a97d-4ec1f679c80mr4657873f8f.50.1797527513533;
        Thu, 17 Dec 2026 09:11:53 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eca70db00bsm3328175f8f.1.2026.12.17.09.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:53 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:07 +0100
Subject: [PATCH v3 17/27] selftests/landlock: Fix SIGURG handler setup in
 scoped_signal_test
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
Message-Id: <20261217-selftests-refactor-v3-17-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Drop SA_SIGINFO, and rename the function to setup_sigurg_handler()
without the parameter.

* Drop the SA_SIGINFO flag: This flag implies that we use the
  three-argument sa_sigaction signal handlers, which is not the case
  here. (c.f. sigaction(2))
* Remove the "int signal" argument and rename the function:
  The function was already specific to SIGURG and this is better
  communicated through a different name.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/scoped_signal_test.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/landlock/scoped_signal_test.c b/tools/testing/selftests/landlock/scoped_signal_test.c
index 0f88a6af9c72..66fec3822812 100644
--- a/tools/testing/selftests/landlock/scoped_signal_test.c
+++ b/tools/testing/selftests/landlock/scoped_signal_test.c
@@ -392,7 +392,7 @@ static void handle_sigurg(int sig)
 		signal_received = -1;
 }
 
-static int setup_signal_handler(int signal)
+static int setup_sigurg_handler(void)
 {
 	struct sigaction sa = {
 		.sa_handler = handle_sigurg,
@@ -401,7 +401,7 @@ static int setup_signal_handler(int signal)
 	if (sigemptyset(&sa.sa_mask))
 		return -1;
 
-	sa.sa_flags = SA_SIGINFO | SA_RESTART;
+	sa.sa_flags = SA_RESTART;
 	return sigaction(SIGURG, &sa, NULL);
 }
 
@@ -506,7 +506,7 @@ TEST_F(fown, sigurg_socket)
 		EXPECT_EQ(0, close(pipe_parent[1]));
 		EXPECT_EQ(0, close(pipe_child[0]));
 
-		ASSERT_EQ(0, setup_signal_handler(SIGURG));
+		ASSERT_EQ(0, setup_sigurg_handler());
 		client_socket = socket(AF_UNIX, SOCK_STREAM, 0);
 		ASSERT_LE(0, client_socket);
 
@@ -612,7 +612,7 @@ TEST(sigio_to_pgid_members)
 	ASSERT_EQ(0, setpgid(0, 0));
 
 	/* The non-sandboxed parent is the protected (out-of-domain) target. */
-	ASSERT_EQ(0, setup_signal_handler(SIGURG));
+	ASSERT_EQ(0, setup_sigurg_handler());
 	signal_received = 0;
 
 	ASSERT_EQ(0, pipe2(trigger, O_CLOEXEC));
@@ -629,7 +629,7 @@ TEST(sigio_to_pgid_members)
 		EXPECT_EQ(0, close(sync_child[0]));
 
 		/* In-domain positive control: the child must be signaled. */
-		ASSERT_EQ(0, setup_signal_handler(SIGURG));
+		ASSERT_EQ(0, setup_sigurg_handler());
 		signal_received = 0;
 
 		create_scoped_domain(_metadata, LANDLOCK_SCOPE_SIGNAL);
@@ -737,7 +737,7 @@ TEST(sigio_to_pgid_self)
 	ASSERT_EQ(0, setpgid(0, 0));
 
 	/* The non-sandboxed thread-group leader is the SIGIO target. */
-	ASSERT_EQ(0, setup_signal_handler(SIGURG));
+	ASSERT_EQ(0, setup_sigurg_handler());
 	signal_received = 0;
 
 	ASSERT_EQ(0, pipe2(trigger, O_CLOEXEC));
@@ -1062,7 +1062,7 @@ TEST_F(trace_fown, deny_scope_fown)
 		EXPECT_EQ(0, close(pipe_parent[1]));
 		EXPECT_EQ(0, close(pipe_child[0]));
 
-		ASSERT_EQ(0, setup_signal_handler(SIGURG));
+		ASSERT_EQ(0, setup_sigurg_handler());
 		client_socket = socket(AF_UNIX, SOCK_STREAM, 0);
 		ASSERT_LE(0, client_socket);
 

-- 
2.56.1

