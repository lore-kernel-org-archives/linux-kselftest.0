Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962617;
	b=IMXzSPRe49L6EPj9ZPpZY6cy06GBpFCyxyyGeWNIjfnjMVn4o3iqOvKyWndsMh07DjpQ
	 mBNA7ModfUE2bvO3K4jt5Jko9PESpNielCggeTJvYkHmYAC45nn3ORVtPJVAuBwGDdg9X
	 agIVFDXEVxRgXc3oHf41KT5Ff045M6cEVBMCo42Usu6cZIkT6runus0KAZO2GDdoID/lY
	 o+MWw7wzoH3eAK1C6XDcLVddVQ77HAGua32WVqgF6FpK09mgCh5WGV3bdNXh+R91ImWGa
	 4xmK6v4SFZZDjdixmkxPlvLLITE9qqMW2f0N7++/elRn5cTOe1tMtMqKu8gTnN0DBeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IOs+fyB0LwsFvHgnbTuhVtIxDOhwKMxwmFBXH2U0Oa8=;
	b=3YHw9lZyl/vwhmbFOqZ25jQr+8TwkmxS8XGfjWzvYKZPtS5LUCd5aDkFiX0laeNPqFzO
	 MLfO1jZLhSR/Abmd5Gn/HlcOhV61TTetd7Wy4apK2XB8Y4xR8baehVyM56j6T55MDMVx+
	 Oo3foMnsnR8A4SWb1mMR6JSTN719oRFSwLmrYTKv99hhOLxn/+aQVbn1KavuzWN4wXBGq
	 7HUUnmOK+RWsLxqebm9rKPEzDIv5Ee9dv1rSfBjOJuyoq4T8fgHjaaXFNQh5Gl9HPOEwF
	 TwPFs31L12CzZa4II6xVfeatRp4uZpEnOol2tcs4lXiN9iGjJHhzh8P2ht2GMGHwnpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tlX2UzeF;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E44C60A3801
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 18:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E44C60A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tlX2UzeF
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so10166285e9.2
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 10:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962615; x=1798567415; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IOs+fyB0LwsFvHgnbTuhVtIxDOhwKMxwmFBXH2U0Oa8=;
        b=tlX2UzeFzvoHTVrgWPvy/dcjLAtQu3QtiQwqcVi5TA37Pab8sCX0/Df8Oh8vabFalF
         vMUfVC96ixo1NrVd38oRUhnrsfiLOETJUzIz32KgUEY0iUEAwZjLVTcqlUufgt5AqxIK
         KQ1fWywcXMo9fiEvg9nFP2ff/4WOJQmcw4fPieEYtx90w3YzJF0qGKjHGHBndO7N3zIt
         YAMXRJ73KpH67a+NqRYO0xkMjkQzFErtR1GrrGf2AEh2DHcjVybedJRfcctY3kdUwngj
         9R/gxR9dZCTKF4QNYcAbOp4UjYe1/PtKLbMbQn0zWkKQxFNnQViriJPv60sEo3a/gKWN
         qnmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962615; x=1798567415;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IOs+fyB0LwsFvHgnbTuhVtIxDOhwKMxwmFBXH2U0Oa8=;
        b=ntF9YNbQvCjbsftz+zyNkvh2FcfZy6ElfDI5uzopKwJ7ky0pUHCqDp1mUFVngbVhhR
         euikkLb1V9FB+p99w4YkWq6ByHeSMgN36IoUEL/9oCPP6Z9sVsQ5mQSNb3MJY7ZeX5y4
         L2nRm51DEVypfdMsZRhABqoSP+LDHgix1UT6D2+uPXPTlGdAJ0TqfzcvelKMWlqD01/D
         7N/3OBkC2fLhvVDcG8YMPR1ZtDJ4EQlwa0T8+GkhqAy/K7orCIPISXVS2uTDjsAAFt3T
         vTGAji0BZ2AnvlvCeZitMkWsxB5ZBDNP97j+GMyeTNwxVkbqY0mycsfNubflR672CxuG
         Ap7g==
X-Forwarded-Encrypted: i=1; AL+hErHKdI1PVbvqoT2lCH6Rn7W4alFk8h40V3Aml88FaOlxsz1ir7qA4naEJpVqWUBmMVmrOmR4SHlGi9oqm4r3ZFU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+YW9ualFNl3r1fT64xtzqd9pVpSwX/NgaYI5ql7bOGv8WxmQI
	Hv1KEC6J0d/TSmxaI6zbMJhG0EsqeKD2xicsLeSXdRg1LQGvZnqHnoUj
X-Gm-Gg: AZFdTZdOLTVoAMVedMEW9j0Zh1fi/qW7b1sn9jD/652VC9zoH7MnnrIIL1VHKwTebbT
	PXicdd3VAT4RueNvYlgCeY6xVeL4E+sSoNkZ4tpzBfNJEnr2DFfQEAMDzJ3bcs6cu+PCd2pC0Wy
	CigEEnnXy0sCKsHYospf1jSLGzEIgYuO9xATRqwQ1mzK1pM+4xnLCkzJj2wSbfppO54AuMJ9xMo
	5HFCUH4J7q40qV0rk5Bj5CONuF8SMwBW90DXQdX3K0G8hTOypt3ZTkxpTi/1U01Q3gz52TQkW6d
	30TWMnLzqyqML729qDAL+JwqpaTxJUfKKSTNSLa271apjENF67CxwuzWIg3mrnmPwk6KsTLQD3V
	6eHC1UtYqrVAmO3x9cEA0b3WFYsWny8nP3+GvuDwCpWeirvjOtHTy6GykDujUPHYkans9ahPvec
	xuNBEesi8MKiTU5RRNnHy+rcOIbtgzvSUL+nA9Kbsq5az7JCyoGb+AWletD3V7DvS3jmZUwqo1j
	ilWsQI2ISKUUw65DqiBmdGZKybmgUxHdKO32RAp6HWXCuAsNKmNVspj9/NlymRVH2QQuBAJDbWO
	+BJaWmF/XeqmKyGRbZy59zBFAIY+XdEa9WNMi/KClRgNO9PIMrfmZ6k2OU9CGrX/wG1hR2Hzq5I
	=
X-Received: by 2002:a05:600d:2:b0:4bd:cbbf:ef26 with SMTP id 5b1f17b1804b1-4bdcf8b1e9emr40660275e9.25.1797962615470;
        Tue, 22 Dec 2026 10:03:35 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm21656941f8f.19.2026.12.22.10.03.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:35 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Tue, 22 Dec 2026 19:03:12 +0100
Subject: [PATCH v4 7/7] selftests/landlock: Do not inherit audit socket
 across execve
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
Message-Id: <20261222-selftests-refactor-v4-7-b1eced66ad41@gmail.com>
References: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
In-Reply-To: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>, Christian Brauner <brauner@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Pass SOCK_CLOEXEC to socket() so that audit sockets don't leak across
execve.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/audit.h b/tools/testing/selftests/landlock/audit.h
index d23bb2ad3a30..8dc21bca8eea 100644
--- a/tools/testing/selftests/landlock/audit.h
+++ b/tools/testing/selftests/landlock/audit.h
@@ -441,7 +441,7 @@ static int audit_init(void)
 {
 	int fd, err;
 
-	fd = socket(PF_NETLINK, SOCK_RAW, NETLINK_AUDIT);
+	fd = socket(PF_NETLINK, SOCK_RAW | SOCK_CLOEXEC, NETLINK_AUDIT);
 	if (fd < 0)
 		return -errno;
 

-- 
2.56.1

