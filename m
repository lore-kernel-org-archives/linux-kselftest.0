Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798552725;
	b=wN0zMy87pQXUJ9Yjg7rpL0T7rGUfbZkmMaEwYNelSQoK8ZfEysNroP9B7QFlK0Xjn1pP
	 WkwLMX96bnqvaVmcT/BNLexvx9ixe2YmBrWvJpEVqtqxuYIDqVsDBZ3IAulf6YCL+OJOA
	 QfaaZFahFUSHBZqqFHT4l5zktrjdhW18nEUilWQf9dPUjlXi2ZXlaD+CcELxwgdTpz7uo
	 mIHnjZgnghMjQgjHU7wBciw9BNipLYt05ZFMqZou/qPxFSUnagUev9MBt3HAIPYPPxhO4
	 tUqb8dyP9GEdoHFRRl7ow5xZkgI89WFMdA6YMtRGYSy3t+WHTRxOUpQdyrqF+QvfMHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yBqL4hdnCgAI223phPMLC7uqbBdjD6/RYhvLc+H8uG4=;
	b=dDAcTcRQH1kLRNLrfPH90mmBIkdaCiwX6Os//O0slpw0SeuoPK6uLxbt6HoUOqR5ezfO
	 OmnXNGhwgcg9rziDnBh5bf9QUjd1pj7DZMbDatyENzUX4nB4fONf2xoJAUE5KR55m7yOX
	 7xIwWjpowIHWyDCO2rjrkITb4zdD2o6/X1AdxpzqIZqiOzyYDnC850l42YW0IdOL+28Sq
	 Qd1iMFLh2iQDzrijXxRJu8aH9qPpPUTqeMTvYW8N1wtaLApCYMC/SZsOzb17KDdl2/dwe
	 aGaNGjgZJYzsrn5Tv4qcS8lvStt//Jilrjg+QLc/obiDnmHdm8qtiMmhC1XTq3Bz1Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wtJd7eZk;
	arc=fail smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C08606A691
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 13:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C08606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wtJd7eZk
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b9638d228cso21694987b3.0
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 05:58:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798552724; cv=none;
        d=google.com; s=arc-20260327;
        b=niuqSR59G3cjf6xFWxM09vs+eGYcowzNnH1Wb8SztzGLDu1e/a/kxk+pAuh9rtw2tT
         1xD+UiKWwKUR0Z1i0O/w86YvyqF0ccuSiSxTMy/wuZUnHm7T353jAHXgFtQy2DqPF8bo
         UTKZ5RAKrMVO8VN1pwVpV0z4jqBHwOZUiktf1w2fG4Av8OLxPBWeV5GECpRTf9tpiMhf
         lAbhXAE/z8CQ80SE3XEiB3wOzbLDbq5AV+zhBRIDUW/r5e32mD9Zr7BOX9zHyY1d2tD9
         4wEMc+Ld2xPFO0RULLnXWr/W6VOezjBNPaFA5tFkEl2qThlD+blN4g8nWv/ER9HfjKm8
         ydGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yBqL4hdnCgAI223phPMLC7uqbBdjD6/RYhvLc+H8uG4=;
        fh=OeyQb5bZkZcXYgneenFmKCdDRCZVxV98HELtpOvyv+Y=;
        b=q0QdFOg9+a/9UVBMVZRK/OjL+QAFAsQ9bPQdXBa05i++0xajTdeEr6ANprqL7nOis6
         hZHnq9MSFTLRKjdc+YBzkB7/gO6tEkSvWdT10Pzk8C9MwtdYHANQ4oc0ncyFYwqUkWLo
         2/xIFI6nHfvswdBMyPcNSDBpYUWThBxaJ48YBrM89hizbHAR4wBCYiHQ2beld68MOUI+
         wXIB8FjzTMQbKqpVY/kM9aENTvZIXjfufUAHflH0DdnTo3Bq6ij7Jz8xDJzQWAhwbfr7
         oC9HLzRR0sUl3lkYRvVV/XZ6wXe7fkIBvjm4vU4g5itHg79kB7Umb7eEu7MNtjkecqOt
         minA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552724; x=1799157524; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBqL4hdnCgAI223phPMLC7uqbBdjD6/RYhvLc+H8uG4=;
        b=wtJd7eZkjmyZ6+tCk6vc5WriqbpF9BxJzN5GWQVdKIt+QM8Y6Xd07PWYEjeJpsftUy
         WC7dUBEbIWhmOh09ifW5u0kgfQWk7SIBVJ5r5rdFzOzVX/AOfJM0Mvabr9oFnvPV8l2+
         nVm2KZYg6uOg1ac7iO287G57Nacs3Jk10jr7bfT3eW9qCzdebNe/8tCP1pzecZSfY2SI
         q+vA77gvzW2I0az6wnXtGZrGYyUZ699faDMzlFad5CsLC2DAY0r4Aj5bBY4wy7eqXsb1
         6cZUj+8Q7YKwB/a/YEW4CneFxgSklNQbPhZgVcTlSVm/x4ZpUJDOvHIgHz4yO0kyIjKK
         2znA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552724; x=1799157524;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yBqL4hdnCgAI223phPMLC7uqbBdjD6/RYhvLc+H8uG4=;
        b=z/vgC5zV6mg/cbEfjRgFAhaxx7PZVM8wETTz8fVzlUXgPiqxafHdaA6Qnu9C1LNIPX
         4RjVzJAWI1PXV2fAidz6yW2gtXwae/U7pheL1jEThHMEPZTzdQOjdQZ2CjQXL/ns0gBO
         kiaZMex2LD8lO4WiEmJw1Jcrj++PalleFhQoH0fXfzO2EnGfKztLLrJ2k+krSmLWxewR
         7iQuaa2KVC1lzr0c4f4xhRdrgzKec3ykKM26qe13twphDhatOAyVjHXAL7dVfP6cd4hU
         MZDVEmFj+KKgrAM/4sRTivMrHotuBDV3WeKfIQVQnTCvZjLajp2+BKv/i4O0rHOERgGH
         XLAw==
X-Forwarded-Encrypted: i=1; AL+hErHVWwyCH7WiqgXZCq3Q9e6w0eRzjHnUOQ3BxnUbcWDz+qLPoq74TsHwG9t9ZUYuUHVSN2gLUVgV69/v8dz573M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx5akuuC9nQwx2byZlZvVVibEwfDvP54UI5Zhtj6P9KsB65OnU
	AhtrFJOOjEHpKnLrs9CJHObeKEa2K5Aiwie+Rj2Fw1X+Z5eulaZmN1FVsCbgdgUNsPm7Y+/td72
	gI4qp4B+DkmGxHVBBSg4XPgylqwWt6Ro=
X-Gm-Gg: AZFdTZfkhqUHqxJZF5+sfO7GnWv4S3IFxq0FxK4cbp28WUelrQLmIldfYXuEr71A6qT
	efA8frqH9yA/auXFMmJAEZTEmFwZRNjQev90Xbxi4jsc77hGmDbowtivy1f4RyvIALlRP5wFj/1
	o2aoqmzD5HIGsnG4Eka9NTNnTSN20SOAR1jz7VMT8UpsnDMrxK2z8JSoC8tJ7k4NWcgeWEnQ1iu
	V0c8WFiYFjlR7j8tfsBIlvCWakLOpsrtgSt5j8gLUkS39RMua+EL/cfRGuvpCeu8FW9oqNLAi5l
	hzqmrlEmWsTR4NYngFJpfZaUb6c3251J6iSBqzKIsTxITh0u0Iv1NZ14Q9pXfMwlMrUtqdI2q7o
	w8F290Y9K/TCz8/OKEX3NmTbgih7IizbSsF5koqcm1sNueM9mfSWWndVh
X-Received: by 2002:a05:690c:6d81:b0:8b8:ed51:b4ea with SMTP id
 00721157ae682-8b911b6ed3cmr81173537b3.30.1798552724403; Tue, 29 Dec 2026
 05:58:44 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228-memcat-p-kunit-v1-1-1826184aaa8d@gmail.com>
In-Reply-To: <20261228-memcat-p-kunit-v1-1-1826184aaa8d@gmail.com>
From: Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>
Date: Tue, 29 Dec 2026 21:58:32 +0800
X-Gm-Features: Aa3M54rasmcsBkhRHKCciLu1AyP1Yh6R1_iu-jqLXy4aZ8XBPXBthiXdrMVYth8
Message-ID: <CAHS7tt1y8VafLKF9LydGpyMXWe=0=ONO53Nf4Z3qp1BHQCpHUw@mail.gmail.com>
Subject: Re: [PATCH] lib/tests: convert test_memcat_p to KUnit
To: rjbalala.thefrontier@gmail.com
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
	kunit-dev@googlegroups.com, Brendan Higgins <brendan.higgins@linux.dev>, 
	David Gow <david@davidgow.net>, Rae Moar <raemoar63@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello everyone,

Adding the KUnit and kselftest maintainers and mailing list to Cc, as
they were missed on the initial send.

Link: https://lore.kernel.org/all/20261228-memcat-p-kunit-v1-1-1826184aaa8d@gmail.com/

Best regards,
Ram
