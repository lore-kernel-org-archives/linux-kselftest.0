Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527521;
	b=wKegmmuJxvG+Ka45NuZDNcQOh1qsdhBye7a+fJUA0rgPQXXHYs7sE1OvGafR9bnKZnhG
	 TSBQIXNUESp1otydsSBCWGw3Ha9oGoDEJ1vpHnWkFuKz5wA+w4Wi1ZYoOTFSPWaGnZGgZ
	 6ANUEUFPwpMfDXSLBPni+4NuDR4Kv0317nvxCSZTDVuBkpZF0/2SHP4+evPXn65EoDZqn
	 AXLbNqxJPJUJ2LKDE3nAh9tmN8bZjrv2PwXpaMa6HFPPJ+CLqrK/0Nb7cCzdJEuYSiwwP
	 cGZMN5JCa4wsK+B/7xFbEX3tGBat8/qN/h5GkhJXSs9jhdUQ8XPkcKJQzjp0d5PzMiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=h6GPL6nI07Sn60ia7W9Gupm81HETbkDyOuofRdY4NXM=;
	b=U1HyBnAZeyb4sQOB0s7+WzSOJKLS9Punaf4v29uiR/pMpk/nmnD7Nev7+2TE1pLarKPQ
	 I58YwdnMma6F7RUtcS/9NtWawwJMel+ejHTU4Xc660usMxK2r3g1p/u1K70J7FNtFrN4e
	 qrq52dsNvOpkHqWpsTBOhMJBWCFqFkvlE/SP8h7w72tI5UQGZciJ4LGb2h7xoMJEUo+pV
	 WiREitIZdVFPVnAk2aE04eka9KOt4s+9YBmwF/sAjxA3ur76SMs5tTG0RMCpRrKVbXlqs
	 HsVmnfuGDsiD0Ly0xdqSHrlZNSVbURVdiV1ES2HvVilH9JcHASyuLiOt3G6K9Ea+Bbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKbBU1Q5;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F923606B4C1
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F923606B4C1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKbBU1Q5
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso9077515e9.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527519; x=1798132319; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h6GPL6nI07Sn60ia7W9Gupm81HETbkDyOuofRdY4NXM=;
        b=JKbBU1Q5qHbEQXddd/fbWlac1g71KtdGQpx5o8cVA4rO3ssRDYY3+KvXZpeMQO3+lJ
         NEVXgEKcoQphS4WPdGsTtFxBfBsfrtrZS6EKVMBb3Vguiyvl/hbKyQ2Z/u1MBSY0CBCQ
         PKpHY1PDmz+RjHxQd1nynelTdm+luAe/cG9Ev7r1/BSyaMnk9DTcFf0jxdIltBFlQTBr
         +3ioDP8WdkQm5cmO75nv13mVna+K2b2Kzup6h/5QB54wkC6+aeEyZbz9n+b//C8eQUd3
         gI8Uc1huAMehG2bh1knaAeiIBXuiwPgNJxgIyiQy5u+bXgxGL+1ze6rXZW6aY4POTLlh
         Zofw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527519; x=1798132319;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h6GPL6nI07Sn60ia7W9Gupm81HETbkDyOuofRdY4NXM=;
        b=dozl5iDaiu3HW0purHAFOydos6QP6+F0t36mShhRTDF+XiIM/80We33gYIwX54aBRi
         /wSmzMFIafIQzXTIDQsE97ODWnJlCBSHObdteOz8rI8XilZIBKhOsMbtJqLN+ckbFGvn
         fWTHogl6rW5XyioU65JqQISckG9SETPYS4NSw9Yi292H+tgyp1DKoD6CEX+WhL5bDrlo
         Pvv7FHmxDE6nQSwcgOLAfGcLefJb7jaIrEKUEr4oqevFARLRf+dOPYNew13fH/BewT9u
         jt+Ot7dpFjAXJsbgPMwy70EtHHu5O05tD3U/aSu7/m1HIqOYJgHbvL9/GtKisTlQ3K9p
         2H7A==
X-Forwarded-Encrypted: i=1; AL+hErEEQBLU5qdBig/kjbPWlbd+l3V6WBCRYO5rUnBtwA+HOU46ty2AIDIe6Xz6/5T2azt1EArM/QfZ9VHxKOT6ElQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbLjQCjv2SqLFrwI9sHI9zQcCkxsO57+esZSeCRO03gqtHJKma
	wm7mHhdVVnlr0C/Ka7tHp0sgnb+kJtWeM0NoCcwSiG5e15kf4pWYtFPL
X-Gm-Gg: AZFdTZdRoG4sQfriJ2a2gcVcfJSVoVW7vCta/pkxPNCzn1sv0IDOG10bvxYcgOV9+lO
	xq4nlTD2an328NHWQO+QfAcF6rXmcZGNblr2+WiUFf23/C0DVokqY7UxyVWR1r+wU6OikGykjGQ
	D6Fjli8Lj9C2wKsn7cTzKPdKNG9LmJf2XRavhdOLCgfvkBnt6hSs1OmUiQm/5MwWZdsEeYuDdb9
	24xqWGXN9NFwYJV0ubBd2flqR7ClCBjYI0pSjwm/niOW+1sLOr6jV9xe4NPYG7ZG0PZzO1KE1E7
	sB7ACIFd3kg9nG5Ju5trOJE8wUTMErf5VXqXECD6NN1k+uERnZyMbLWiO297n8xhtbNGyuPLmAG
	UtS8BXC8962Mk4uUa07D+cPLxi/ZcX+Hv3Vm+V+DwdLExr5kKXGaccwd1sCdGwVySmWVJdFJRv2
	5dTePRzUCGaaAjlwa1jZi0YFErjJS+2bgzdCMJQ9FhWwQ1JqixjZAee+2WTiSK2x/Wb0L6m+cCP
	IQuCpOZAbwqsUozfQ0li38V0aFTjhav6G1yyRY+j3H0mSHAu5GisM/CfpCY5k/psRrLTjO9Zzrv
	fWXO7hxwyZvulcDa6WSQJ5c7R4lUbtAoHoZz2Nu1TaqmEqx/QXHRT/6FGYrBfqQ+1f3s9HST2Mw
	=
X-Received: by 2002:a05:600c:4e03:b0:4bd:8f32:ac1a with SMTP id 5b1f17b1804b1-4bd9e0ba925mr46521555e9.13.1797527518695;
        Thu, 17 Dec 2026 09:11:58 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm13671699f8f.31.2026.12.17.09.11.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:58 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:10 +0100
Subject: [PATCH v3 20/27] selftests/landlock: Fix the snprintf() error
 check in matches_log_fs_extra()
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
Message-Id: <20261217-selftests-refactor-v3-20-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

By storing the snprintf result in a size_t, the chunk_len < 0 check
could never be true.  Store it in an int instead, matching the return
type of snprintf().

Fixes: 316d06b01130 ("selftests/landlock: Add audit tests for filesystem")
Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/fs_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index e78e1483e7cb..a982db01a87f 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -7504,7 +7504,7 @@ static int matches_log_fs_extra(struct __test_metadata *const _metadata,
 				     (extra ? strlen(extra) : 0) + 1;
 	char log_match[log_match_remaining];
 	char *log_match_cursor = log_match;
-	size_t chunk_len;
+	int chunk_len;
 	ssize_t escaped_len;
 
 	chunk_len = snprintf(log_match_cursor, log_match_remaining,

-- 
2.56.1

