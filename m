Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527505;
	b=McEPBlDc96IDVvHZgPvdGbVzbGOsKYvSOU/5e4zS3xV7DA+pb8UrzzXwxMvCXPah80tH
	 8k0N8vzZs7cdtcIB6wIxPXucSsmvJmdtyccmhI/7qpEf/sxp8xaG7uRZnSPvfTb2ThfNF
	 nByGmX13QlpG1uKf14u7LZes8GwDiyfW9V1VClhMVxfwMaSr4F6MmYeKDoWUdbZnagczI
	 ByPgUwXW+zUjE4Di0p57x+eEhILC3CF89nCbpNFfrRu9B8tGT/vFdaqocT4/VPmGbmtRV
	 o/JaozlONbaDcvA1+7vSoJoO/hXI9wD+QLT0BqP30Uvg8iGebjMtuKKoNn+weRQvJOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0nFAdaH1wN5KSoMhPNrSkMndpau2aJY8gWTQ5I8+wQU=;
	b=zCB6RNJXrPH85qgz9kvA9r9uU3rAhjLLLZBy0N4RfVuhhNnFZaNQAYxgUFNw+me6ZP+T
	 xxqkagL+eb83PvYsctKAO+paWnB3Ot+kvjSNdwB7bjP/bsN23AebZ3JvfH9uVVCvShvFl
	 +KoAMFL6AEhfgspTDaJnLxfmjHkPwWALRKitb9+GWw5N2HwDB9Vdodif4Z7aaZDizjQ6v
	 fzlp9wGJeq79u+w2vpcXgNry6/G6VuyASijM/+qH7Cv9zOdsQZCmhFe4pEbaCNatvWwIg
	 7iemEPfhll9LrV893trHyS/FUCU8LWAfbOI5BpqofK3MSNcw/jWjFobehAn6+rFI67Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndrey4W5;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163DD60A3834
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 163DD60A3834
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndrey4W5
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a358881793so666752f8f.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527503; x=1798132303; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0nFAdaH1wN5KSoMhPNrSkMndpau2aJY8gWTQ5I8+wQU=;
        b=ndrey4W5rtQAgEDeqDbWPmsehji9xX0GIE9F2I3F8lbTxytmhiu6SV+CsfdK8vEW8x
         oSly7DXfHH16U3vV/NfqcNkTv+/qV1dgSoENezEXpDGs7UQ49Vv/BDX8APwV8Cn1UweJ
         mPO2qdKPwEw5vg7O6DDJ+EECIUHj2oP/JS9tJkHBSPv7EnQZj3qTW4ZY74hgXiOnPOY/
         c9MGQ4Y76ssOeekwAhFuYcPdl7uhMswiofEgpzqkFTAJe4DhJ0OrPY2/yPD+MXR76IQs
         kfHWsOQiT1UoKrWdE0xJC3ED/GPY76DeS8W0Q3Bgn/LQ+CSJq4OEMLNfqybeoXE+MSx7
         cxpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527503; x=1798132303;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0nFAdaH1wN5KSoMhPNrSkMndpau2aJY8gWTQ5I8+wQU=;
        b=eeeQYRQxBIwWCm3VocWk1kjF/Si83J3pvxddZJNBw9c/xRbuOC/WDmnhJbjJwrFAf5
         61yZyCFgBkrhmsHRr2/JAHbLZV2oO14ZIAhJKbdw7W/IjeGbLFPAnJBe2mzhRvHQOe5K
         S4zccnO7mMRr4FkJ9XnOdSxjsgUzAFOZEhvXCyShoGjQR/rQNLfNBz7vVNwtSdJpIubo
         +HWnrjZP6HXZWRvEod45ZTHz6N2sAx3ihQV5/CfsYxy4Vzm++Y8BItzKiIRgv9GPGazd
         56fCsyptYty1wZ39989X6RVVROffYPmY1dYX/T3Bo+ELfuEPlRc4/xQUBL/mq38ZKAPj
         AA8w==
X-Forwarded-Encrypted: i=1; AL+hErEQbHM89Hx8eOF+EaRgSfQFCyWwCIT+zuRUR9/6/kjsLlE/oBb0nSwUpG6VZg9K0kYEPNR0529UlFY5xlh5EwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUpLLHTzzJXKqtPLwnvYwmNuvTB2e1Ziti7D23ukrQYpku2fWW
	f7DIJNyf1DmudH/6hosIXucG3AZDOoz6FwKINHuB8a6UZOpamIY9jS0c
X-Gm-Gg: AZFdTZdBXvtOhKbZCKtNSirWf29PSAFjPvejZ+/2UQVT3jDCOt5fEy9wRwa0xxa+cAP
	GYzP0y+5sSewSf1h8b8d4AwJ2Xp+xECQ0ZRmEZLU3opgqEBHdfBBhgdiQKmF2/DnKMYPUYtEPJJ
	WsUDI6IAWWs3wXpFCFLHVfqKcNrEZvFhAzT9ZcZF6mt8w/Ctj7DTnFAIFkbA5iXijzBPuFDOu62
	tKohndpQW2y3S4/gG6EWdhGq0lc0++ILDnIypbv4Iq1GxRy8xd6bakbsXVFeRYmaAJok2szn0ny
	hJB5VP30BjKU4Bdl/ac669WN2NXtmF2c9b6sgd0CIt0A/RQ7xxvsL/uLfN/dK9esN8LMAPy9ppZ
	R3HhWr5ze2Ykh2oI8GHWVKbrZiAAK+HjvdCgjEbRwV1nt+2BoVZFlxX4jpgAI1P5nj2KGxT7c6n
	q/UpzKF/klXio4cz+TWE1dbfE6UrTUI9yXDsSGDTNJkvu5TD2g20axTsD8zLEN6Mi5kh9lO2fjV
	ORDB76QGziRUgP7RP9RsysvgT4cbrrljTJgYdmyGsdWzsTRKx08d2HQXxrf7ZVVwKaynHBCTF27
	Cwrki9JWhbQQq3noCCpGxANgkdiG23m9uElbCQezInWmmAvIsaQjxAzXAhuAq3c6aM8oVivrakE
	=
X-Received: by 2002:a05:600c:6308:b0:4bc:3399:c9a6 with SMTP id 5b1f17b1804b1-4bd9e0cc8e0mr45290115e9.16.1797527503341;
        Thu, 17 Dec 2026 09:11:43 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm187251905e9.9.2026.12.17.09.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:42 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:01 +0100
Subject: [PATCH v3 11/27] selftests/landlock: Assert helper results that
 are used afterwards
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
Message-Id: <20261217-selftests-refactor-v3-11-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Some helpers check a result with EXPECT_*() and then use it:
cap_get_proc() in _init_caps() and _change_cap(), and
landlock_create_ruleset() in drop_access_rights(), create_domain() and
create_fs_domain().  On failure they pass NULL or -1 to the next calls,
which then fail with misleading messages.

Use ASSERT_*() for these checks, as create_scoped_domain() already does.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/common.h                    | 6 +++---
 tools/testing/selftests/landlock/ptrace_test.c               | 2 +-
 tools/testing/selftests/landlock/scoped_abstract_unix_test.c | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/landlock/common.h b/tools/testing/selftests/landlock/common.h
index 28375d0383d5..d26002a8ee16 100644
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
@@ -93,7 +93,7 @@ static void _change_cap(struct __test_metadata *const _metadata,
 	cap_t cap_p;
 
 	cap_p = cap_get_proc();
-	EXPECT_NE(NULL, cap_p);
+	ASSERT_NE(NULL, cap_p);
 	EXPECT_NE(-1, cap_set_flag(cap_p, flag, 1, &cap, value));
 	EXPECT_NE(-1, cap_set_proc(cap_p))
 	{
@@ -229,7 +229,7 @@ drop_access_rights(struct __test_metadata *const _metadata,
 
 	ruleset_fd =
 		landlock_create_ruleset(ruleset_attr, sizeof(*ruleset_attr), 0);
-	EXPECT_LE(0, ruleset_fd)
+	ASSERT_LE(0, ruleset_fd)
 	{
 		TH_LOG("Failed to create a ruleset: %s", strerror(errno));
 	}
diff --git a/tools/testing/selftests/landlock/ptrace_test.c b/tools/testing/selftests/landlock/ptrace_test.c
index 10371c1830ad..b951889cd6ca 100644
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
index 5e8224623780..55a1599819c8 100644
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

