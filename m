Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798401585;
	b=Lkt14OaZpRB/UqItXBhzAVwmNSbd4HpiU8lggouYbDI1bx3MgutTjAZ5guWHcmYmY1KI
	 1QV2BvgYo1kJGhvXzEXTyB4btAFvrz7vgxIqvozMtbHJzL5Zv5acGh6ILyE+0iJ/cZhri
	 XPius3TIF3jCoDk5ys8h6iLO1CdHkdsQ18rYOKyb7K5bnPn5bjYK7vBKMmxK7hGxZ3ijy
	 dIqvIDHqz7s60sbkKjZnSrV599PxJwCgcEyOP5A+9ymnB7p2WjMAno8by9MkaHATwsZOB
	 HyEK8nH+DUWt96RA43hDvkw2SQq2Uol4CLkpgqXduHsg/7YOB+xIvNc8QWUXfOec4yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798401585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=SjTKZxmrsN2SA2bZylMJBBVKLKq7j4enpHkzvouI48A=;
	b=AXlBLgXxbIat7sZS99KvLm/D6vWF8CbX834kp/SVgWiQev2zRDotWrPBae6AR0RiUPOx
	 4FyEosfp8hwP1QfbZ5UU4urUQPWDRgmKRr0e8q11qV0dEMo2oxpTvPlSyXoF7Z/EnmqDl
	 lwz3sQfS7lCfIHmX/U4q/MBRGszX7EQYN6pE+Z/NRTHG1N2AuljwOb7K4e9Nz19/OD6uu
	 vaz21uMUZZW+/yCIHl4JShrq55ISulutA1/UhDI4hOWLFAk25tqKsIKQDs6998o57jPOm
	 iwf0L1LOAd/pP8mEUXiJC/Qfxc75WdK05AnWy+b+1SqnRIbx2cansNmF9ypqrK0qoQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDTYfANe;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481A9606A31A
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 19:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 481A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDTYfANe
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso35753755e9.0
        for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 11:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798401582; x=1799006382; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SjTKZxmrsN2SA2bZylMJBBVKLKq7j4enpHkzvouI48A=;
        b=aDTYfANemJ9UNNLUQN/7g9FlTqoPE0NMyTcClmSRpHVVqadqi0jS8f1m3Y3HqQMHep
         5LA5Em1NesSZOF7do9IAX+JvSBo3Lr4xptoQlLJmCrTW8zkHYSuoS8ZUw0IvWuoCt0v/
         dTEUgoNf1fWO9ZDjWyAwBFm/Xuohz6W7rEyAR4BhHz+EHBeQtT6nW2M+JTygrG6t9tBb
         Jcy3kdcHia/WvYAVgj2NFKtiOs3xH3YzTOydOPSAhFlcK5ngO1jNpw7uJgDZgS/vCMpP
         ZSfMo7HGSy0RjBgw9CNkUyy2JsBfDzoQL/8vBa7VxnDgjvWsRZjaevWSASeDJbJfZZYD
         m8xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798401582; x=1799006382;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SjTKZxmrsN2SA2bZylMJBBVKLKq7j4enpHkzvouI48A=;
        b=WNIyvV9VWRyRMYoorRUaIQiWdXBSgDWHsW/JRrI+u4t53/+YKsiZT8cDl0dQpB6mon
         RDGsvwU3Vsk0/oVXM6VdbkKl6IIEYSXa+2bPg70gcE7Mevc5UVD2eNrzUGTbDq8jxjSF
         zCawHqGmM9htrDRZ5tQaP7xFuiFE1xz77aa/enlkNJHQuxOv2NOVLueTaM677W2i7598
         vx2UtslBjWXYWWKjMcy8EqzgYmRBPC3LUtfvnAAB6pzJkmgIi6oE+Vv/2nKzfK2wm0HV
         +kF2VXa7VqFajkNmO//+6ut1U4UANUXodDddtv5eBjcyrAWM4RzOuwPddumuDbKhQCmC
         XzBg==
X-Forwarded-Encrypted: i=1; AL+hErG1XyhI1IoJXJ9FvemLB2SKFHZzK00fFAXZOgM0ztD7/KaG98i6pM/+ThTTfG5zxFdDGP6gcO2PAOj2uLPDsRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVeLgCEorqWJPW9z4Uzy8b+uQLlOyBbbFBQPomyNQL4bp2a5jN
	2NB+GJxjNskxOL7j3zHJCr7Jelk2hcBkYU4I1k2Hu7nsnYf0XywBAXoX
X-Gm-Gg: AZFdTZeJBKC19vPRUOYRUH9hkc8fiwGiQjHgT1JtCaBGWelpEsKH5A0t8jFkM6MsgAY
	MSNEKBs5UtA1ks2BShHdCgEjimxxqP+r9H0PUtLEkbAxp57bkmHMGXZ/IfJA5ND+p4HqAxRdEPB
	7K8UOYJnUrzNzBtt3/PjtBBzcEyCoilE4Nemhm6AjPF8aEw6JOwul/liva+G6xHz4+spTfSw1G3
	894Cu0GXSVZY4Xk0TsIiBkAFgDEsJhC5mJZ4TVvfEkfewqHFb7Z1X9N1MrQzD1dDWr8h8tG+wa/
	HF5M8lji3N4e7AbWp/FPKg2DjcSD4u/MLhWbg4z402M+lO08zzA7j4vBAOVGeKoD8978VDCwe7G
	7JJhPCn4+0jq3iqeMWMurjv/V78l6YtG3ktAOM7X+mSZPdMHxfDkXEGwNNRslmn1QwiK79oXT2z
	GAjqj+k8RxZRlxGB5WmIpXnN84aJMtLTw2fr2jIIs+foBmez0XaSY7ywIs9GReewP5/XkKbdJft
	hn5AQ8ZEhShYVWrprfLN2Z/g3utu1JfZIMSy0snFA6h/QqLdwCLvIfItxUll5AQdlVkxZRNGy0k
	tW0lvLr0ceA8Z2CXyuZMDMQrizmtLVEyyz7TAVrj5R/dC2InSrVtfD8eCqhtiileRg==
X-Received: by 2002:a05:600c:1d01:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bdcf8d6685mr297806145e9.23.1798401582476;
        Sun, 27 Dec 2026 11:59:42 -0800 (PST)
Received: from [192.168.1.252] ([2001:818:ea89:7900:5e73:4c2e:6c44:5c72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm57028667f8f.40.2026.12.27.11.59.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 11:59:41 -0800 (PST)
From: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Date: Sun, 27 Dec 2026 19:59:33 +0000
Subject: [PATCH] selftests/damon: install _common.py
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-selftests-common-py-v1-1-a2bf148ec641@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTtgBmzRq4iLmvzREZuUTBSl9
 O5GXX6L9xYyFIXRoVuo4KmmOTW4TUf+OqYLWEMzyVZ6JzKw4R4rrBr7PE058fzm4CD9EOK4Dzt
 q5VwQ9fW7Hk9/2+N8g6/fFa3rBxm2Vct3AAAA
X-Change-ID: 20261227-selftests-common-py-d1e267dfa9d5
To: SJ Park <sj@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, 
 Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798401579; l=1104;
 i=bxrrosbusiness@gmail.com; s=20261208; h=from:subject:message-id;
 bh=fRrv+JVLHSzzlCYqzvfivfgWdJFBNF+OhrlHRgRcZpo=;
 b=lOGo7VaZtb50ZQyKmYFUsuTX/87i+Jdhnp4iyros1hrxN9XGu89vE5oO8idhUuuWuguL97+5b
 35zAfagV8SuBd3oF+s9G5vkfzo8zgzjhARXVgZ8K3HR9eGqOdRxGTxz
X-Developer-Key: i=bxrrosbusiness@gmail.com; a=ed25519;
 pk=KM1QkBkYvA3nQnry8mB1NdkNa6LYq1rcCFck9zuD41M=

Tests that use _common.py fail when those are installed, because _common.py
is not installed:

    ModuleNotFoundError: No module named '_common'

Add it to TEST_FILES.

Signed-off-by: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
---
This is based on damon/hack, since _common.py is only there.
---
 tools/testing/selftests/damon/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/damon/Makefile b/tools/testing/selftests/damon/Makefile
index ea16b5f5112b..3b4b30a68cd4 100644
--- a/tools/testing/selftests/damon/Makefile
+++ b/tools/testing/selftests/damon/Makefile
@@ -5,7 +5,7 @@ TEST_GEN_FILES += access_memory access_memory_even fault_memory
 
 TEST_FILES = _damon_sysfs.py
 TEST_FILES += drgn_dump_damon_status.py
-TEST_FILES += _common.sh
+TEST_FILES += _common.sh _common.py
 
 # functionality tests
 TEST_PROGS += sysfs.sh

---
base-commit: 568f275daf1d5f96dafed43d4c05e3d0790161dd
change-id: 20261227-selftests-common-py-d1e267dfa9d5

Best regards,
--  
Guilherme Pinto Barros <bxrrosbusiness@gmail.com>

