Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527497;
	b=ymGMLGZi2ULkHkKfuorEY/gU34Od1YRXGwmRgXVpY39fCeBxDHUDYjOMXBdcW9+giSyd
	 s7dJT4/1MIPiS/M69WYIWvCoelS1h7YwmXusfx/vpAdXdHe6fY7ekFM0tFuJYv+4xJj+T
	 gZtpOwEYvPI1scxhKOf8EEbT1HfRXys4+QCLZ7GfFV8O6ms6R9QYWTUaL+r46J6Cn7Cgl
	 ZU+xADE7Eyp6tpu2LEQGkVCKomEBYbhDsYuntlStSre/ueEhFTJGgTRzfbB+OU5OgoWeI
	 5EglMrRuICVIOtip86gptfkxkjzhVlQBFY7mT5Pq0bHFavyaDg0e8/5OBhAZMZmXT1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dhK/q79p9ACDzMc36WCGEho47R4FooECA0ie8LUDjBc=;
	b=s8O2K434G767WdgNOfXZjvLPREGHJ85MzNh5JtONZIcW1HMOZnS02t9WTfBkYhZypMVT
	 14S9i6T+B/DcaQDB73osGW7Pdo6cwN2ZCcpZy2804t5T7UMplwkKDU07j7ViKst8eMf9P
	 FRs91uovpcHIcf/KNp1oPLneAbheUFVfrNmrXE3I/+hjQ9+Os2KbGzmlD+rCiUj0XPuA7
	 O15sDaJuYVln+P7T6ZhJ88UuF8kHqYCFmXHkl9W1P4Ax1GX4zcGBidBpqTI9vrusDsbm0
	 Ag3q4LjghQKuXKpnDUdauE/R6UBy0tFywrRh0Thkkeus4EaaYHvHJWxmcQvX/3As8Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXpUmI5k;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BDB606A68E
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28BDB606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXpUmI5k
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so8863955e9.2
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527496; x=1798132296; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dhK/q79p9ACDzMc36WCGEho47R4FooECA0ie8LUDjBc=;
        b=EXpUmI5k6tR+0zkhMSbKZZas7WZIfsfWJc45o26Ctu+FJUP/abP4GW+5QD/8R/0gGu
         4GVukXPYUa3XtYK+BAqzJY2gGWDz1pEB5eFOEl0ptIy9Sj/naUQMB9Xf34xoAd3hq/mZ
         4LVgCD+FqwFX4mrzTxtvsl+KCEz04q30nd9aIkdDiaf2H7tr1aLN8VbJoyOvgXfTMitd
         XjKjc+8QYukCDMx5EbtpI570SqGOlgWhjhE/8eVP1jitOdXOLj6+5ge7wewZgM7Fb1r5
         EeMqVy05S6OtOGhdM/pgxL3dEWudCT0kgEpOj9MkQyXWub2CkX6lyrhjD7IBE4hduMXq
         HF+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527496; x=1798132296;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dhK/q79p9ACDzMc36WCGEho47R4FooECA0ie8LUDjBc=;
        b=SuiyctjjTewFrB5nWRCq/d57KeD9HDhLlb9e+7xdcTpzwLAUrpHvXa6tatwKbt8OBJ
         bBrXB5n8DBop48xPmnXnzy0PmujIj36Lff/7tiiHxhyt7lJtds4WN5mgV1iHifHY9TYV
         1euc9gZrq4Xj+LKfO/n7j7AI1unFrCLw7LDp/6QFxgxO6cRaOfAH6BDNUmwRB2Bbq93b
         vKtBaNE6E/kC8DQzmV+bHEd609oUxYOKByVP/or44T8IKdCirnN653r7rNAlwen4IJrq
         Zx57Z0h5mXvdTwAoLbluXgo2IHtpnnn/e0tntTWX7QidRWPdkwXEoaBDPHm/poDaVODy
         VGJQ==
X-Forwarded-Encrypted: i=1; AL+hErGn80M+aMvi50yw45lr11/9Zfikvv8z4KwxQpqI7L3oGHv7JKp7J3KSwElASu5jETvrgjY+YYC4osgRLK86cb4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEi/KUSjiK+cUayopC0tQPXb1g9XE7zsMcO4vSvT6z7u5F2V+wn
	zD9fg7uec4Sv+x7N7kF5GRUSj9BiLNKVLbjMQK5c0LBEV1CcaLdayLVJ
X-Gm-Gg: AZFdTZfs+YZ/4Ev9Sv2E9dtikKRFO8VG4iJP/+Wjobi3jQVKuHjf5P57zYV3wvnMWiD
	4UqeobIpWMJZp3NyjiNIaqBtJ0DF3BHVY/D8ofqpyEyUxUuNTobAPrJUl45vd9ywSjOwwfiGHAO
	9c1HGw1YF5tDp1nSMdw/sKTxuKU/TdjauBpa4Kkz4wmPln99Nu9Kvb5jyaHZBG7Q0xBqzeNnSSs
	8bUpSzyehhoQfz+KsCZyg7TiF4jHTuelcNxoNnagYoUHqhMGWvk58nUsr5pDAwMUTCDGP0ShS1o
	XG/8lYRwC5JWbubhejoUL3KEMOfbN0YwaixT2KyTIaGDIn08H0Hn3q6ciIeD5hlTOm+IRu1DFxr
	1Of9T2IOtGXZW8MqDt64ZUhrnTKxaWZbREYjJDwvVM9SbrGvoXMynpBv+gWOZrrI33ry7fRkAdq
	rXuXPVPZxwzoezom/KyvH1+jvjhCl26ZXdeFdcJ1HvVY4uLwfT2hIZTilxN3FA0B/mclMeDycDk
	NNMDJsIc7bZSh3vaS9JaTWtv3UNA7u60CJlt2EYn6OtiQC/qgZKx9LrMwTQWdifnzXqgIzPatgZ
	eLCNltAA6kND3WIrrCovijq6p701bF8EtFpDz9BS7AnAekI6hxxhEe6DBUnqCS+GArAejsHp/bQ
	=
X-Received: by 2002:a05:600c:1987:b0:4bd:81fa:b086 with SMTP id 5b1f17b1804b1-4bd9e0cb125mr47863455e9.20.1797527495586;
        Thu, 17 Dec 2026 09:11:35 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm145136185e9.6.2026.12.17.09.11.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:35 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:57 +0100
Subject: [PATCH v3 07/27] selftests/landlock: Fix the ruleset_fd check in
 empty_or_same_ruleset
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
Message-Id: <20261217-selftests-refactor-v3-7-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

ASSERT_LE(-1, ruleset_fd) is always true, so the test does not check
that creating a ruleset with an empty handled_access_fs fails.  Check
for -1 instead.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/fs_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index 48c1f896dc9a..fb7db4e1cdf3 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -1456,7 +1456,7 @@ TEST_F_FORK(layout1, empty_or_same_ruleset)
 	/* Tests empty handled_access_fs. */
 	ruleset_fd =
 		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
-	ASSERT_LE(-1, ruleset_fd);
+	ASSERT_EQ(-1, ruleset_fd);
 	ASSERT_EQ(ENOMSG, errno);
 
 	/* Enforces policy which denies read access to all files. */

-- 
2.56.1

