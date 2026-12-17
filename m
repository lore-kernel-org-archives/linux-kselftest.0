Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527494;
	b=mqDJCWNa6aNpOhjHdK5McWIm6u9l9XLs9M2UGeCXmD6g8fNkydzddPFF2olCFQIDaETs
	 faTqglEYV/+CoeAbBD5AoWEVpq6VrUAN2LwHr3dq27rLthFanEke3pnPcMNYRds34oP3Q
	 bPGO7fkEK3Xb9jjNDO5s/QsWMQAKzcQpeqieqwZgdegoc4WaZIKat4d3bHRr/gz4qh8ve
	 upw4+0ps1GZPCcYSxy5D+gJbl7tmn4B+rnK/yXCrUNlc/qiM7Wkz1POJxA4yEGjOCDes1
	 mfc7jIM6x6NVu1nx/ti8UXHt6IjkoBCvse/wEEKq9uYS0e/fSFIkDY1A8BRCPimVfgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=sOCKuqKAoUyLn4a4F7GbOPzt8V1RUliEGP/IFBKuRj0=;
	b=oK07cwtJ1YWkDxF/yCFCG2bY/19fi5bpJ+oEkpkyAAot8tlIIEncdAP8lT5p1heNEGlK
	 q+TD1oUblTvw3sScZwXoI1tk7Nw/h4NFCKT4SW14mf/BO2rtAaZ4/SyXL1+2QRvOMYSo4
	 3SCk68/MY/FgfenXr45XA+oGIVAdsFKruwO1liR8TXnOhLuqsBKcg1H1CBNfTizVlNOdl
	 BFyXYwwDD7zWwjknvR6ZT+Z9UolRxcBVJc+J92JyRiN27oxKTIyUGe/MXKy6TtCZaDGhK
	 H0lDi+IBv3DpRFpRxQib6Krds3T3ZgKXk+zSYfjtUX4oG1C4lwjexiwtlfiSbSrPf6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wHXtTcot;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23696606A685
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23696606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wHXtTcot
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so7537295e9.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527492; x=1798132292; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sOCKuqKAoUyLn4a4F7GbOPzt8V1RUliEGP/IFBKuRj0=;
        b=wHXtTcot/9YJoNXIHftcCYplz104ZnI04RlwIbgQSxOug0t7tVw5o1tq1SZ5lh3XoU
         BkQFO+n+Bm7XE7A8wc4ukW+O1evilxdGBDyPeIqOtgrLVtwQcTt3fLWiJMoQxRzO+mfs
         rwhcz39DgQ6yEU3ZnuaNqcV1luQr5VAL+mGjKjQx9P616Jkbwiv+xpyACfJCxVOgAI5F
         hjX0VOe6wr2Hcb6MHz7mPfPqLnmZBNzfPY3HaESOpJC/PPnx8eCMATpDhXVhtddN84tT
         /DRbzgFl4Z+Ej9QBRC+athxsKW56kC8gWsFuECAGo4FgBE4VTR4AxPzGHq5rPQapS8JZ
         CBNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527492; x=1798132292;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sOCKuqKAoUyLn4a4F7GbOPzt8V1RUliEGP/IFBKuRj0=;
        b=QYZnextLWst0HRGgYgJuRqFmf3UiABvuCdtb1soQwa8f8CEKrJHScNkn8i23YMzE+/
         zByJu5A9yF+aYujpr2JWLaBq32/BjTYHk2EPtBYKL6qDmQe/RW5Iq3eZrgJ3YFm7g0LN
         SPHLv9vvB2PCag1ms+rF5LAemJkrP9ie51Z06w2YyAPJXgqaYWzBWXWtn/cUGnEGpMFp
         F7yuNKYCFtvb1JINimW96eUdAA+Ubl599Fen+6i7BEeWlk4PJPxFpy2Wbuo6GPke6tVE
         fI33uSgQ91ld3+AMLCVBqIoMZJbdqxs2AfrxnLIQM5YCrTl8gyVAQ463gdnpZJt53C4k
         psTw==
X-Forwarded-Encrypted: i=1; AL+hErGJPYocFJNeW6XhtfWVHW3OgTcqP5NDvxWB2DyS0Ykq/zb7p3BlYQtrbE6dA0g0lr/Dygefb/TppNpxWPGSyHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzygpy817Ppj/vhXRyeVohYtxWjGJCsvwj7iovS7ICp72ugEbb
	6iXuhAUDIVzLcBCgb/693IBtjJkGA599vEanvus2QI0qdfKmUfVIQAnk
X-Gm-Gg: AZFdTZc6RZAKsjAyGBLcGHOY0IRGKEe6RWgQ+Q3n9alBrk/kXa2AxtuFYbRyUJ7JBbJ
	OLYxxhvaxJ3AhW0OW94XR2OLSgLExuX54Vy0D5NawR4GAA+ZkQcFrwmBG2d6PAgtp32E+Bp29/Y
	RAYDMCagNzoY657yy63607CfWsO19X+BXCNemw3dDitBD99NMeR98maB4WiyIZzjZBy5Dl7KFOi
	w4lGRjf2wGlUBuToKu/U/yUQSrhkYrKbw1WQ3cXrFa3uuuGZJwoW2uGxyjtkYrUuEQHx/pjZPJR
	54Z7DDM4EyWRKsoXMTEJOjfqh1bI0+nBofchp9uvEy4uh7emEaWg5XF1GeNAkcxWdU2cx+Lya8b
	skkWTbwGdjmaOwac9ToNmKVehLu3vYoH+GcyNP9OvRpBtFNTmYbCcmwmCKj2mhvtnuwsEnqhImb
	MWxJ/DpvMBGznHlqdFsABFImRpGnN43CoomHb6Qtbckc2Bt2Q1cO+7A4NVj8AdCKB4a2pQThh2h
	SQBVRATTaf1OYGCJbDcISbXRsgSpf986j9ZSiTCkx8V+n5PCBieY/ottLmnSSpKYotlZ6oezbl9
	VvGvverT7BDZHCJUHmDUVjtkrStDGearRY/9d5A0AMA7SBjXs8JMR2fKYPHJU0kVfmLZM5uNnDP
	6
X-Received: by 2002:a05:600c:4694:b0:4bb:e5d9:d4f with SMTP id 5b1f17b1804b1-4bd9e0cc8camr45125705e9.21.1797527492212;
        Thu, 17 Dec 2026 09:11:32 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm230207905e9.14.2026.12.17.09.11.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:32 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:55 +0100
Subject: [PATCH v3 05/27] selftests/landlock: Fix the openat() success
 check in fs_bench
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
Message-Id: <20261217-selftests-refactor-v3-5-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

fs_bench expects openat() to be denied when Landlock is enabled, but
only treats a returned FD of 0 as success.  Any other valid FD falls
through to the errno check, which then reports a stale errno value.

Check for any non-negative FD instead.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/fs_bench.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/fs_bench.c b/tools/testing/selftests/landlock/fs_bench.c
index d13a88dcd1ed..78d1efcb2d20 100644
--- a/tools/testing/selftests/landlock/fs_bench.c
+++ b/tools/testing/selftests/landlock/fs_bench.c
@@ -189,7 +189,7 @@ int main(int argc, char *argv[])
 		fd = openat(curr, "file.txt", O_CREAT | O_TRUNC | O_WRONLY,
 			    0600);
 		if (use_landlock) {
-			if (fd == 0)
+			if (fd >= 0)
 				errx(1, "openat succeeded, expected EACCES");
 			if (errno != EACCES)
 				err(1, "openat expected EACCES, but got");

-- 
2.56.1

