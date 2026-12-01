Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135231;
	b=WVF7prp+4d/hdU0SzRjn5yUvpoxblTT6v25RRySJkErUzUT5JnZK/DFMwChQ5GG+VtCT
	 ta6SHCPj3qosSCQU/ZfMHHX+xBPfn3Q+QI5u/zlR09gWLN2XRGMLr0UBZEZp1ck5yO2Gc
	 461e1tgBUDBhgP+x5c8oDCN+Uwede2iiIMLT7fIzRgprX6GLVZ85B5t6vIZgF7Uc1Kmx3
	 L/PShhK9g0LcN/52CLE23sNqQ35kNFxpIjH6T0fyaZhAozkZohfwWLzv33itIW6CXgr3I
	 qSRwuS3YrVhTqW4CkM3smGyq2WQpJFDrKmdLDR50a1tOyHfycXsbZm5fA9wPDQMm5Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IXSHK0IOGtrDMoT3rqF7D9cLMzeVrD72GbNXv/p5tHU=;
	b=LyRN1lIR1X9scELE43janSOKKEgF33bYdftW7XCnWDBToDAAw7NElljal16RJfWdQ88E
	 QhNYGhVYMNt55AShpKwkYQnabLVZbIKEZD+pZgsgQzRALNBpWN7sUBoG+qNvuO/jVAKpQ
	 x0qsPPbuHsBwp/GoBqfg6O+9N4Ut/RnIIPujZ8170cqMAzph35tnFlzy4Q4BEilAo19UF
	 KqfuhPKVB7ntTLuruZNAm0maAsLBHt+eT1oN9ePUw69OnkPdq8B61zoVGiKBtvjgo1GA6
	 3iYOZi4Lig9kCXZ9lIE7t4eDo85rF3kOJFmd5xQvAcfelDBKxxVsgZjy2NxqVPuZpRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DtZz0pYg;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978E2606A684
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 14:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 978E2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DtZz0pYg
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so7482009b3a.3
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 06:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796135230; x=1796740030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IXSHK0IOGtrDMoT3rqF7D9cLMzeVrD72GbNXv/p5tHU=;
        b=DtZz0pYg4iZ7LKOPirp8zdsfkLIFaxoh+8gF9Tvk/UVDIrlKk93tBYZ3jrzjHFZzwQ
         53OtVAzaL54jCsCN3aarrHWZzZD/cavgVIUKi804YhUPqbaJGXR6v7ryF99mK4sTG/gx
         MJ291yLon2M/IDVvlrSjg8YCF8ez6mcXcLR4RRzIiangA5fHhPtD3mCWgrdVB+8MVDMR
         zadYZHVsBJ2XJM/4PLwFbM0/fAMwUf5V8mIuKfbqEc3Nwxs1FNfUN4fV+g9886SNVuah
         F0ZT29sMVCaLTQog+eBGXTjO61K2sEcHFDde6Ca03dO61LjJ5PeT1vNTB7YzQ0+oYQ8r
         LuKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135230; x=1796740030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IXSHK0IOGtrDMoT3rqF7D9cLMzeVrD72GbNXv/p5tHU=;
        b=CmMA6A/qSKt9GuwBIKuRNS5K/mxqiJMWNozu3JcdlyfKjsZoq3191HFs+MqecSFhc/
         NelFunyitZxSNUDAL/ClxrVQu2m/JXgAqH3Dzc9DNtB3Q1dgRV6cbOEvU3E/SBq6zE/r
         1sylZL/MThDwwtJuArLCvW1r1GNBol2o2fU2NTFqRuAw2tOXJA7wZwbvfvfk4fm47beO
         IXMbtMNsXVlWMiVjtRxcxxzKaJpyQwBKe2WDk8ZXcJHY0Zacg21Lrc9TuQcHtsFdBA7O
         3GXDfdAOOe+kzYPu64Xi602ohdVKYKNY4dxrXlBAknv6dFWiLsyygClg4le560870bTk
         OVgQ==
X-Forwarded-Encrypted: i=1; AL+hErFf+d5ag4MsDpbrHIQpFiyhnmq+T+RuxcGBNNy543xaLHhsJsbtZKssni0wJe7NJwtNQo5MCW7CDRvbmo2dw/k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JJpJHTU/Y0jSTQ697YVZ9s1U9c5W6HYhq31F9hO00MVykdbKM
	EuinMwtuZRC73NBMG7OjGNBKAcbzTyAjkHtaWNvabNzI28iriE14wiRO
X-Gm-Gg: AZFdTZeA98+SRZ7zW4Mxvbq00pUJde1HTXQPwSMzZ0NwWKXgCHGXtKL53q9BXYvYRp3
	YaOlY7ewiw3XbXhmzVk7/m+X5dj1RND9UGWtKDuXTOct8GktcMbXKPoBn94nHKKozz70wIUqVYt
	5c/NDIqIMRScYGN4OqQIC+J/I8aNPlL26+yl5sgwu1ZqxFyLguNSM4DSpyre7HG3gkcpNQGd4N6
	c7I4Ggq122wzbFXCD5ul1+s+PUgTC57goY0QrzXhX++xGln3zmGg0QPJPVcqW4iAV1letfIhjM7
	A9X0piSlfu9jqgHzfoG3Q/rdblXTL11HY9azweZ7TO1NRuNcwLCTroqnSDIy4PzUiPppKiguJL9
	sKkP0R3L/NfDdkc7tO378TeWo3/6iFnlXVLroGfOooeDRI1qCz0Pt5LwKdebdkAEpJz4dBnhu/t
	9DH4ZAr3lDtDCLC39twNjgADqb46gfw7+5cBdn+q1WYAWyznH0r8ah5+BtZNhWYDYctnTWu5n3Y
	CErNa5PzerxL9SETxpR5Z2+qkxAhRaEytaENYgAYo3Y2WXmwviZs08ZcJuH7sq/opZ3sO5vwmKe
	O+5lupDGNY5DNLr4a4LsRWaBuvDppl83zyQ8Rc2K+8NuHuLQ7MflNMMVo73i7G+payU34o8Zf3l
	wS5fKkko=
X-Received: by 2002:aa7:9312:0:b0:8b1:e8dc:c8a1 with SMTP id d2e1a72fcca58-8c87bcbd110mr39643633b3a.22.1796135229784;
        Tue, 01 Dec 2026 06:27:09 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077944bsm20280798b3a.2.2026.12.01.06.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:27:09 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Bamvor Jian Zhang <bamv2005@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-gpio@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] Documentation: gpio: virtuser: list the accepted direction values
Date: Tue,  1 Dec 2026 22:27:02 +0800
Message-ID: <20261201142703.900902-2-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
In-Reply-To: <20261201142703.900902-1-rongh7426@gmail.com>
References: <20261201142703.900902-1-rongh7426@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The direction and direction_atomic debugfs attributes are documented
as accepting "input" and "output". Writing "output" fails with
-EINVAL: the driver accepts "input", "output-high" and "output-low",
and reads the direction back as "input" or "output".

Document the values the driver actually takes.

Fixes: 91581c4b3f29 ("gpio: virtuser: new virtual testing driver for the GPIO API")
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
 Documentation/admin-guide/gpio/gpio-virtuser.rst | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/admin-guide/gpio/gpio-virtuser.rst b/Documentation/admin-guide/gpio/gpio-virtuser.rst
index 7e7c0df516..236e9d5f54 100644
--- a/Documentation/admin-guide/gpio/gpio-virtuser.rst
+++ b/Documentation/admin-guide/gpio/gpio-virtuser.rst
@@ -159,8 +159,9 @@ Allows to set and read the debounce period of the GPIO line.
 **Attribute:** ``/sys/kernel/debug/gpio-virtuser/$dev_name/gpiod:foo:$index/direction_atomic``
 
 These two attributes allow to set the direction of the GPIO line. They accept
-"input" and "output" as values. The atomic variant executes the driver callback
-in interrupt context.
+"input", "output-high" and "output-low" as values, and read back as
+"input" or "output". The atomic variant executes the driver callback in
+interrupt context.
 
 **Attribute:** ``/sys/kernel/debug/gpio-virtuser/$dev_name/gpiod:foo:$index/interrupts``
 
-- 
2.47.3

