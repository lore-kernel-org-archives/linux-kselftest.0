Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527490;
	b=ngbcslZHv3lF0xKADNmgp4DgLysnsTzGeUVpcL7y2jNax9sAlxZkzDYWjIFfUNjtCoXQ
	 Ps/lCMxe2XjmyshkEI2y569nJ9JVvl8+eS/yCYEj98wBIon2371aINLWDtIWJf8thl4NU
	 hdBlZxlLzaW+s4JWkI5CklaVMgYlgjFgt/gAc4K6SHuyFJvfa/2/cHjgENUX2numfo3Q5
	 Pa4RRBr7To6gac24skX+Zl2OjURcuUuqtOF9njtxELd3vzgOlaMORPnGVJSKul1/3heYb
	 TXY+Vk/Cvy+MRu/u88bYu3nRYvJm66CSFx1WbUiu+takMKZxkH2zrOD+WXMFT1UbPtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DbDYviLLu9G7istOaHg+fk6iWxYjAwtGtLU9KlB1Yos=;
	b=oayZXkmBp9nhwsXFyNzRj1p786cy3pQCnHkD/pNyuYOYuEfmXfOkdO9PVLiQAqCiYaG6
	 xTO89/kXNFgu6/fCsFJVu6LJx78G4sGAau6viA3vGVT328DzrjpDlB++qJSRMb4QwFRjO
	 cX1ds/jlTkKwPjOU2jpFHzuP/N7MknIqDBFj9ecSTLZVYi/hkZAqfm/PFEwjJg8UUCxie
	 JhiQLW169muyLPk8io7Vr5xQJ56m4zGU71MlrC4rNwA2v+fzm4YtLsJBlep4BGZ5wBeWV
	 k2Tpgz0jRmtUZ0R6Ci2Rg31gibf1QcBbAL1rGeeX65hPCYTUqm3mTYMA1U2DV2M9CYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H8AfYdQZ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD74606A6A4
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BD74606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H8AfYdQZ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492690dd5daso757042f8f.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:11:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527489; x=1798132289; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DbDYviLLu9G7istOaHg+fk6iWxYjAwtGtLU9KlB1Yos=;
        b=H8AfYdQZpXV8HWntz1SRG8IFDifb6zzhO5hoLaXPvEGT3oYdDpU2mnnmOsbcJs0DVm
         YcMhVCLeFCW/kc0LvtApYi8CS79YeYEP6fA1Em5XSa7L2wW3IWM+3XHzAalCQ3Tig5vK
         EXrSGrwKtth7eCdHnMZBf9sTpXoDKfOoeuKyRnC+H4T+zFXKGNOCw0/wpfE3dcnMt0Zy
         nf4F4N5TUD3hixAP3guN0wVuRoJIkOfjjNIkkGrBUhHGLN6wgIOzKcbUzz8J4wRzykyJ
         dY5ivqen2eprevtBBM+/KysBIq9i0i6UAuFJtB+QVWnI3lF7VNY56Qpj+B3vRkLvhp2T
         hYww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527489; x=1798132289;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DbDYviLLu9G7istOaHg+fk6iWxYjAwtGtLU9KlB1Yos=;
        b=Ext27wIiDg40gmBdkzeE6ySY+ElF5piipiOI2l+pR09vQR2A9QMWDlhtYXdw6lgLkm
         VNS6X8Jxup72HMRxl/T8qKWL+3smwMIzvvW67T0c3heUhfyiyCKNTXDpMR0o8WbNIiQ1
         ZX3Ro2CkanJBxt+cp1/Uu5kN9HUj87HfndDTZRlFQrk7PT4G80/y0TT/3idg2FkrJ0yK
         5dR8aVK7BEGDJis+Mwx3PGAhm9VNQYWt0i6DCwi+Tp3x98Rt2/ICtwt3+NnDnov325li
         8C2/4kSByGHVqtKnv9pwv1KgmRXNP7XVKGdEoCzHkexQfN9zZf435myQcdSkaDXFReyN
         NvaA==
X-Forwarded-Encrypted: i=1; AL+hErFTof7aiOOvnzWr/0Q7eAEffr1h+bekmYx9Pfng+aIph6kKCABpRzhkZpb1EzJeQ9Fuq+4iavHXL6y3Ejk0wcI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0l805TfXUhcUwi/Cd0B5UVbN8i18dC58oSYifGi80DZXnElwx
	LH0wDD+SkckaZSbRAm0DKNNVJYYOV4+owdFMvgOeB6cetD6s2v53fD6t
X-Gm-Gg: AZFdTZcaOc5iO2u0sHTF+PRH18BKzl7s84jhYVLG78fd0Yid882FKFRXKZwKUsf7UqV
	EnjKgnFNIFdajLKJFzbkcMgfqVe/1ds7zg6zVERVxy2Ep1QgUbxnK8IgyIl4bZEwRuC9Ax32eE0
	kN1EzI20Spt4wyvSExiy0VAn8K2UxPC2URjVPycZ+6aLU4vVXNWQ/5g8OmjM0FMVrRGQeLje7jZ
	pyMnBN/LMgpibg9+8UYf5L04MkQx9PMPhKLlSqIPWw4Dh43Refd2erKr0BLFgvq+ClcPFF0NnAs
	99yRlfikP2QThrYp5jDACtB+nmR+PtiQYajaeOlIVymOAuEimKJQKYEghASFdkk2Q9UoRhNHNSO
	A1HEXIqcSzM0jmyIpWsj1t9ncvcbnGD+oARvtCLxplRg3WVdBdo4kt1l6K9YSYOKZdlMFjlMpmh
	NUZs5PpJ+Q48Ja3XyJd5wmHJHZgHr9Lzjv8HvzdWEca+nWyI4VwwuGCoeYY3Ze59sbjeztpxgtP
	7Nl2ErANXltOdl/z1nv0xRQDsYilMAUO07i0qJknwQaTFJn0ZekUNVDp+5b66PKoR4mswWwh56r
	h89biTnEMLPFurSyJq+ClOjAQdup5OOytzf92lUStlzxjYPYhyAHMOUBDm+xLwXb0QfqXSbz/uQ
	=
X-Received: by 2002:a05:600c:8b6d:b0:4bc:1e19:74d2 with SMTP id 5b1f17b1804b1-4bd9e0eaa05mr39921705e9.35.1797527488790;
        Thu, 17 Dec 2026 09:11:28 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm231792125e9.9.2026.12.17.09.11.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:28 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:53 +0100
Subject: [PATCH v3 03/27] selftests/landlock: Check the thread result in
 audit.thread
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
Message-Id: <20261217-selftests-refactor-v3-3-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

thread_audit_test() reports failures through its return value, but
audit.thread joins the thread with a NULL result pointer, so these
failures go unnoticed.

Check the returned value, as the other thread-based audit tests do.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit_test.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/audit_test.c b/tools/testing/selftests/landlock/audit_test.c
index 502a0825d877..81cb31aa32ad 100644
--- a/tools/testing/selftests/landlock/audit_test.c
+++ b/tools/testing/selftests/landlock/audit_test.c
@@ -227,6 +227,7 @@ TEST_F(audit, thread)
 	__u64 allocated_dom = 2;
 	__u64 deallocated_dom = 3;
 	pthread_t thread;
+	void *thread_ret;
 	int pipe_child[2], pipe_parent[2];
 	char buffer;
 	struct thread_data child_data;
@@ -270,7 +271,8 @@ TEST_F(audit, thread)
 	/* Signals the thread to exit, which will generate a domain deallocation. */
 	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
 	EXPECT_EQ(0, close(pipe_parent[1]));
-	ASSERT_EQ(0, pthread_join(thread, NULL));
+	ASSERT_EQ(0, pthread_join(thread, &thread_ret));
+	EXPECT_EQ(NULL, thread_ret);
 
 	EXPECT_EQ(0, matches_log_domain_deallocated(
 			     self->audit_fd, 1, denial_dom, &deallocated_dom));

-- 
2.56.1

