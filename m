Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527522;
	b=yEOj8KOlVav9/KHzeH9gcGhXwNt7ikVkTkqDMTL+5RKgTkT8NfZhv95LnJg1SEa3rzMl
	 xSZ5KZxH7ShbxV3CdV8N1WnKcyogDVTwmW/gQSzpaUxktALfR1AwwXMZmVxa8WpGCCyVO
	 yWRqM4ekhWTOGyq/TEE5c67iiXLHVHmnbQlPmehBa+GxtPoxnXcO1IOT/sTYjlSLzX20P
	 lkiMqW4zigetLvfpU33TO6Eayye/XFwHN7K45vHb36Q93rHl9FuQIecD8gHz9xB1pe9El
	 bH89OOevF1LUOX3KFNsCuTyKlociaC6fefcwO/PySfWx7zvwotqZsXKEAwiryOrwLrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QGkzb1dXCppOEz1N5iYboRlJIOmc5VQPc+mEDGnqNM0=;
	b=5hipccgazPsC4QdYD3JpV7kbp/amUtBccaKeItQ9qx2VtQ9OwfDWUyevjwOCFZ26Vbbd
	 6tN9tG/Yyb528Ntrq9bUJpLqIc0mQuQIippTTpZtsjhPSUhPDXMsFtbAd3KAR+hWiGMf1
	 bF4ZQwetwalMMRfPjS+CPQz0+7gt6Xv2111KIX3UYOkty2Vj2NgyethdwpkISMY3F/+Qq
	 L4ZKXDC0Zl5953L+I8gKCoSGRKxFDehlQP+21mY8/+1M+KI654SrOVcOljwuPqLmwaAJy
	 CuNhEToB6l3hHen/cZ+baVKzmae9wnbZeJB+625HIPHaNZh59SZXnj28J5okHnOrN7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oz+b3v2Q;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAC9606B4FD
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BAC9606B4FD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oz+b3v2Q
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so7858165e9.3
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527521; x=1798132321; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QGkzb1dXCppOEz1N5iYboRlJIOmc5VQPc+mEDGnqNM0=;
        b=oz+b3v2QGTcvA6/vdIbCIgd6SW/QWX18889A92NhUjNCPS/mLIJECWJB6dgFXT1x9W
         EBVV4NwTHpcv+jQNWoMjxUtWkWn1ii+bPaxfGEWiH7/3tnkWR5wxC3mB3Wlsz47FawJU
         D2OM+JDgjOHtmMPXz0ZXRWxXrhQMOms4lEh1Ma5Y4u9zxhhV4V2D/EPRJi3xCryNfxWA
         DiHUf03y372a/4IgLfw3s3CFg/guz9cmtOC5Yebga8+jCpLW1zxh1gxff7stnbzPyAaz
         VphPfhktTYM5HbCSKoU1xIJvfLBZgAOWXiOv0Oc5klYF2u6c3TvXtvoq4byi3E+BaL6i
         Livw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527521; x=1798132321;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QGkzb1dXCppOEz1N5iYboRlJIOmc5VQPc+mEDGnqNM0=;
        b=RQNgPHMakvj7ZQXO8xO+oUQoCAhXwW7UsqK+jWEY9h8pLWIFMrwFu332frGx93jL2j
         A0wKXqSKTn1ZGfrNZKxLrMKjIsn8UCUDy+p7gTNv3KauDYPxh9BljpGDkqUnHv/bOJ5Z
         0tTHZEr9qdzBk5OwxBK05f6q68e9vqtZPU6vazRBWL/m25ZBuL8qzya/p5CmeUS5whqx
         hzi1y68I6G9yNfVJ50uUotqtIx0p8f0OEUHvD1Ie5fnnwSB8EUwR2szISLmYE4DpzT1E
         +zpDfTGLGiHFfsXkmfL2RfqPJekMwBvHTqFHaWS0WP8u3DoTiT2tugv/oIoNeJrJbhcA
         IJzA==
X-Forwarded-Encrypted: i=1; AL+hErGcb/hED7+4u+Izi0HuuOQTt1qdob0C13HgWdY0Aadr5AIqHvwg0I7DmL4oaRGd6pk8UTqCREXYxajd6X9ZX2E=@vger.kernel.org
X-Gm-Message-State: AB4q+uF88d98SEdUM/xHNjpgj69t5Qd7gsfnx+2Uin2rVZJtMa/1O6JA
	JotZ2dYC9WgTVeqRd7vu9t9wbqJyv7f5YEaUf3qgLWzPJVTrc39iP3IORnrfaw==
X-Gm-Gg: AZFdTZfCgn92pQvGmICqA+FN8qDiOylW/8WRZ2OIAXH8r6vdXkQWKAyG26nuPRlnCv3
	kb+xbQhFBnlvLPLJj2OV+aA0PRPv6Rix5bg8xbln7cXDmBuJmUPq1rlxQgwNiU3aCL6JqfcvZ/8
	fJzC0BqNhv9OwfM6VY1sxUYboYuEOnT3RAjxiLnd75m7EkdcfkIbHVXVHlNWMYcf8DlmIbk9EBZ
	A0Tb72xIQJWTGkyl1y+65htKV/oqnYNb/AzVjDKRNpj3ZaECNgyjtBgl9s5OYBY6f94X8Y/ZSCp
	vyInpzEAQ2carayY3Am8ZKtDNQiotmp6tFy6fW9hNshknWovUqKSZ/sG9ehpjEdVmeK3wXiq58h
	UyxoRKcl/TV/2qLXxY9iL8TnsUTzWu4f+C5msZ0r/E/v1v1YqaEcjww4PE0a5lJ2LorULJKM5G2
	2WjqRWs85LZwDmEIKcdeY+A4OeP1L0xA1PIMz2DdBRSVww5N8IRKKM+a09evZ89a/QD4HYyr114
	5Ypl/yE9c1yEn++B+INAOp2mIrbZaDcCt7kj5MI87F7zvUeq6uOe0MnaHfKQKoCCt9whpiU6nYJ
	2y1dJVZsBOnz3Njz/V5lwoaa8vlbVXUjgVs2GYbFU4SUhcx21FNHGd2IU6xsMopM9nAk1hGJfc2
	2Ae9ovCYtJuPo8KCWsf47
X-Received: by 2002:a05:600c:3b8f:b0:4bd:93ee:fd9e with SMTP id 5b1f17b1804b1-4bd9e0ce0e6mr40679645e9.21.1797527520508;
        Thu, 17 Dec 2026 09:12:00 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3704aaasm4040435e9.1.2026.12.17.09.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:12:00 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:11 +0100
Subject: [PATCH v3 21/27] selftests/landlock: Use _exit() in the
 named_pipe_ioctl child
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
Message-Id: <20261217-selftests-refactor-v3-21-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

In the named_pipe_ioctl test, use _exit(2) like in other places.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/fs_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index a982db01a87f..dee91d942061 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -4327,7 +4327,7 @@ TEST_F_FORK(layout1, named_pipe_ioctl)
 	if (child_pid == 0) {
 		fd = open(path, O_WRONLY);
 		close(fd);
-		exit(0);
+		_exit(0);
 	}
 
 	fd = open(path, O_RDONLY);

-- 
2.56.1

