Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962605;
	b=ryaDbDaD7BKQbttpLCkpZBURdwQ2RitRSFWoHSQHQwoZYlsEuwprL67uVuL1eEFAnJLa
	 PLZ3ZgJ6hrJqFjWsFyaGX+b0d7p6OkdaAOyVh8zjKQCJ7oNBb/Gde3banQMWOpLT7ow9d
	 9qgq2QHanuMtQX9RkyhplVcQH1AiFYnE0PYfFl9TJUvGQ9WbSLgAtZOiAkzPnPj+As3Xy
	 JZgpcYyWWUPIgfwLbDOUzjdsm/hnBnEwx4v51woMucEfvb5CoBe8Swz1POK+Ddbs04Apz
	 V1mw8YPeONVfWLD62owT5vnynnxVKYSgUpH2HzY+MzzUby5nSosMyFd9bGQcEywJMJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=z/70GvcZyVU0+vWvHml3Qsdo7PH0uyPMBMVUz/v3kcI=;
	b=0f01nq2jQBbYM0SiiflyBNRTcdrzX8rRXlrdtiVCeUe1/+IzvpuYHJb5S75fVvS4OT1C
	 nti2rdGJ3KGNLQsf6ltWlXANGzW6EO6LSbJSUFF21i9vB90Rtx4lQa4F1V7E4+j3yCIXq
	 sEdV/PBy7cv1WHonN7dET3zzfMifXGEpbjFB2RBylO4H/8av0eEw8yTpKh4IyC0bHxFpC
	 bDZJ1EoPsIMggpDGoovC3mU6LVYV51BryRYVi8eWz7CeGDMvMM9xjHtBTf3ms/gWOELoq
	 bP6po3vyT9fo7C6ABtyVbQMwn7Ntlg2ASKddn7VngMyu/4fjl+mjqa7rYRGhnPaP6cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVTSWEVv;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84ED606A33F
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 18:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C84ED606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVTSWEVv
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so10323285e9.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 10:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962603; x=1798567403; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z/70GvcZyVU0+vWvHml3Qsdo7PH0uyPMBMVUz/v3kcI=;
        b=UVTSWEVv8c0HBchz4BcxZznsKOtwRwtMqcKmx/FU39QFGLXW/t+Zk4kQSPgfpEWjdS
         hl/AudWstoqxeXlh+WQv7PnFrfnyEmOG7TUkOQEhh5I6+AApc27VTnztxhXJ33KFIhgp
         xRSK+rPzvau4yKKzeXm77A3TTlCnwvRJG0caQUJfbFcrLMCtXEhFVm6PdW+pBF2bUUjv
         RxJgY34YjWTM5RiWSsaNl6iG4P+LRarCxZBEAZ24B5Trg7OLAGB34Tm+Z4YQ6L4ZbTxI
         Y+FRVAGREII+om1SPhGzNqhopUdx18uL2FeK0mW56YfdIx4DgMJZm3V268zAJvsjR2CQ
         +tRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962603; x=1798567403;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z/70GvcZyVU0+vWvHml3Qsdo7PH0uyPMBMVUz/v3kcI=;
        b=syU5w3LnqAsae6KKjKh6GnfGKKaqEfk4Gi5p0ayraWmG61pmxbFG21Sm9uehksmaHN
         agA0/d2/FS1bnl5WEE5lQuqu2F6w0mIhD6T5wDQHcdcsDqlXZ1Q2eXTdKtwSGgueoiXg
         Pa9C5jDj8PLOaElqZWE5R0t534jtsjzwoOkxLATnMCLvAxkYhGD1Kd4Qb6WT1CMlrZPP
         Kt8AscDz0PXRqQizJR8J12ayhOK1sgQS3SLRAPEq6XDdlCP4Wf/cdWQCIuGgc78+57oc
         KwWT6ktEg8G377m5nFvTXo6KUoBBTbmWDTp3PrYZCuPNuaDxC28psiS56y9LokjRYAar
         pzkg==
X-Forwarded-Encrypted: i=1; AL+hErGFJAoqcNLq8owKFbV41i5ALpYAIwfx+xJb+fw//yHT++KlRxG+p6LY5FLgWFVGvgHnCmcPTreMDeQVUU1CaGQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5S7fWWaXQY1adm8xVG1tuaudCosZAPdbAh8esi3i8D9oodez8
	09f5Pjhw5nOegRXnB/hUCwDz2qqcVNZ1rl3+ecEgKfPIApWZpm/JjMTN
X-Gm-Gg: AZFdTZdNzw9rAXLDvpc5Ap/8sIfNHdgUzgUQqZzZxaMFEoJH9nnhUVsletS2tVzXhfj
	iUXGlFXbbcAK09HOPBAT9jJaj1QxQWshMA9VPN7CUv4+L4ifqzusIQvXUBTgfMCjJi8JrzZEWpG
	3EKRnt6Dps68HisrzAr4u6YbizQplCJ3jmwXVZOZqzxFf4nLM6hMXMVY/SMhqqTKf58oqGbq1re
	Ec5UAACefQElbCaPe3otcKeIKFu4G0hkNIJTimdBQ6HqTGcQicbhxV/JaArXifQiUm+l/IcvnkV
	lhSBnrUiS3vZ/WAznCeOm9M7D3Eoq17rhc3nH+gAtOMyojFdVFgiN76Lh19txXJgpFd599GLBD7
	eoU9M3RCIRDG3Hra4ebjKI2+sCKDTnqmktPweAMqbHhf74UKGCws2oQJjloaR96FU0llcfWvFo+
	8k3Ab1h0Z7epH+UsbbKQDBQ0xClC5Lavxn/ducUiwcmhIl8RSDKyq3Yn3veu7JHDxYP/Fx/bDy/
	NXaUIQg9cxJYDTR5Zs4iS6Uumi23NokMzMLT4uK3UReYmETM0XdCuPbq6jXBV4lkz9MwxZYcgyI
	x/W4vxURixbrxMpB0oL68iXQn4k7c+4hFJac4b1e4DxuezIE7kmW3bWhTKBVLJyTBd717vLuAC/
	wM1/PZmvck51rikUeFSc1
X-Received: by 2002:a05:600c:8b74:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bdcf8958e3mr46774845e9.5.1797962603189;
        Tue, 22 Dec 2026 10:03:23 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm84708205e9.3.2026.12.22.10.03.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:22 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Tue, 22 Dec 2026 19:03:06 +0100
Subject: [PATCH v4 1/7] selftests/landlock: Assert helper results that are
 used afterwards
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
Message-Id: <20261222-selftests-refactor-v4-1-b1eced66ad41@gmail.com>
References: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
In-Reply-To: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>, Christian Brauner <brauner@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Some helpers check a result with EXPECT_*() and then use it:
cap_get_proc() in _init_caps() and cap_stacking.two_layers, and
landlock_create_ruleset() in drop_access_rights(), create_domain() and
create_fs_domain().  On failure they pass NULL or -1 to the next
calls, which then fail with misleading messages.

Use ASSERT_*() for these checks, as create_scoped_domain() already does.

Keep EXPECT_NE() for the cap_get_proc() usage in _change_cap(),
because it does not result in null pointer dereference and is used
during teardown.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/cap_test.c                  | 3 ++-
 tools/testing/selftests/landlock/common.h                    | 4 ++--
 tools/testing/selftests/landlock/ptrace_test.c               | 2 +-
 tools/testing/selftests/landlock/scoped_abstract_unix_test.c | 2 +-
 4 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/landlock/cap_test.c b/tools/testing/selftests/landlock/cap_test.c
index 0bc248cab5f6..ca648375cfee 100644
--- a/tools/testing/selftests/landlock/cap_test.c
+++ b/tools/testing/selftests/landlock/cap_test.c
@@ -519,14 +519,15 @@ TEST_F(cap_stacking, two_layers)
 
 			ruleset_fd = landlock_create_ruleset(
 				&fs_attr, sizeof(fs_attr), 0);
+			ASSERT_LE(0, ruleset_fd);
 		} else {
 			/* Second layer: cap allow or deny. */
 			ruleset_fd = create_cap_ruleset();
+			ASSERT_LE(0, ruleset_fd);
 			if (variant->second_layer_allows)
 				ASSERT_EQ(0, add_cap_rule(ruleset_fd,
 							  CAP_SYS_ADMIN));
 		}
-		ASSERT_LE(0, ruleset_fd);
 		enforce_ruleset(_metadata, ruleset_fd);
 		EXPECT_EQ(0, close(ruleset_fd));
 	}
diff --git a/tools/testing/selftests/landlock/common.h b/tools/testing/selftests/landlock/common.h
index 9789e17069f8..59f6d28db272 100644
--- a/tools/testing/selftests/landlock/common.h
+++ b/tools/testing/selftests/landlock/common.h
@@ -57,7 +57,7 @@ static void _init_caps(struct __test_metadata *const _metadata, bool drop_all)
 		EXPECT_EQ(0, cap_set_secbits(noroot));
 
 	cap_p = cap_get_proc();
-	EXPECT_NE(NULL, cap_p);
+	ASSERT_NE(NULL, cap_p);
 	EXPECT_NE(-1, cap_clear(cap_p));
 	if (!drop_all) {
 		EXPECT_NE(-1, cap_set_flag(cap_p, CAP_PERMITTED,
@@ -229,7 +229,7 @@ drop_access_rights(struct __test_metadata *const _metadata,
 
 	ruleset_fd =
 		landlock_create_ruleset(ruleset_attr, sizeof(*ruleset_attr), 0);
-	EXPECT_LE(0, ruleset_fd)
+	ASSERT_LE(0, ruleset_fd)
 	{
 		TH_LOG("Failed to create a ruleset: %s", strerror(errno));
 	}
diff --git a/tools/testing/selftests/landlock/ptrace_test.c b/tools/testing/selftests/landlock/ptrace_test.c
index 36eb926484de..1553011b0ed1 100644
--- a/tools/testing/selftests/landlock/ptrace_test.c
+++ b/tools/testing/selftests/landlock/ptrace_test.c
@@ -37,7 +37,7 @@ static void create_domain(struct __test_metadata *const _metadata)
 
 	ruleset_fd =
 		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
-	EXPECT_LE(0, ruleset_fd)
+	ASSERT_LE(0, ruleset_fd)
 	{
 		TH_LOG("Failed to create a ruleset: %s", strerror(errno));
 	}
diff --git a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
index 0b9e678b0a29..33339910dce9 100644
--- a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
+++ b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
@@ -40,7 +40,7 @@ static void create_fs_domain(struct __test_metadata *const _metadata)
 
 	ruleset_fd =
 		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
-	EXPECT_LE(0, ruleset_fd)
+	ASSERT_LE(0, ruleset_fd)
 	{
 		TH_LOG("Failed to create a ruleset: %s", strerror(errno));
 	}

-- 
2.56.1

