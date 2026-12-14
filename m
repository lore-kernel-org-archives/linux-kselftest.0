Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272832;
	b=gwQWhp1yD+W0BXh49g5ruZM6N1NA30OfuNH5HBMM3L31m2ubRbTQP17iGvTg/ymPXegB
	 bLzPXilTg/AJcyrp1rpbTQ/ZiqK+FDTFkgYUDG89bMILlCdx3A2GeT+mAY6ANXTO1snVg
	 acOJ1Z//IaH39zavS9WZSf1LE2QQ9+R4YHC0tgDwfNhgyzzNVKpsNmyvDvgO+KVd/xtqo
	 RZ9aiI4vxJE4xtTmXDiUBbMB2wsSR+FuhERWUI3B0spw7IxHhmuxcfFpGuUCaKGxP/axP
	 Y6qBxwUSDnh64eefJhoLXaFt4U5Q05zv5R/kCHmuOY181fsZU4+sRhuizoeTWYXxIxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=GAaVvGsrz6JhXL/aWmQv/7kvAtOgTEEu6IuX7gtGZq4=;
	b=eor1h5sHVcVdWMcPM1ZkvJUWDi+LyefFQvm3dH1ycLF6TY/gPDGwGc9DNK5YhOwTc+/z
	 QUbkVb0LdDr06B7lHBpkAUYVlbU+WJUKyEWOUNNrt9oMlK6B3up4eaGG5rjjHV4wU14GY
	 qhzNcMhrXOqvz711bXZPjnFXmu+s6QHYiQEXeJDv1jQDQy7Ux6yDoZSRNzHULdAwAuQeX
	 TmSfYhjBMbu3a2URkhEc1DETJeI2dGX3guXUIY2c4UTibQUiagv+52m1HyXJKWihaBTL4
	 2BpLD6bfEyHTy3rNmKHDHSWx43fKJG7KGZjAUEoAGrtK2KLq7lQenyNB1SiNk1EPRlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ut9WBBlU;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F09606A324
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2F09606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ut9WBBlU
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1b9caefc1so536568a12.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272831; x=1797877631; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GAaVvGsrz6JhXL/aWmQv/7kvAtOgTEEu6IuX7gtGZq4=;
        b=Ut9WBBlUIdGBRBP8+qJqAswP8CbGbOqBa9wwu7i19RGuCHlzoWj7mHZG7B8ZMBEEtf
         2fZbVO4C9AUiOZcJFAOGYM9V/JCzguUX9KWTHi3wpCYBJu5Y/99Fyfyv3HVNzCq0+E6Z
         8QWt+moOPj72hLtvTiSJU5eIRZIa1nBnL922fOvUfudC9MEeA1OmANftSuWpcyB+EQno
         WMbwbO9IkuJoYIPoZIkCCZQ/jS8V1RsS5adQj8uoA3r4hEoyDnCrecxEGYPyRJJtSbUO
         lr4OteIj6lR2i6zjAOlUiGfZBkO/ExDu6HcM1W50dZmO+MRWeMchxlCf2Vd3ClWemCAg
         cWTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272831; x=1797877631;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GAaVvGsrz6JhXL/aWmQv/7kvAtOgTEEu6IuX7gtGZq4=;
        b=w/4l/Sl78DkG53bJaOwDEHZguEAWQvZSUf3lEIviirITgvwGq81iLdnleDyFrA3I23
         OZaiAPdvi9IHKxmCCMrrm8sTJv4Z6/vDsxp7Z7L32G52Ls69CMaUizwyKypohm7j9J3v
         /jS1APh/R+QcSJt91Oiflg/52kh2Wpzr9MRQfBMxGwKTpmN/Zwcxhj0mkuC+2ubDt0S1
         hnj0vhqCUfszva/WelkRtZ0jQ/6lUsjOuJxwXNomAbFs9saR5z+rQQfB9SdKGhjrO0O0
         OS3JZ2k0NTWVTRUgAAMnd6zs57UMu49hjeEeNQfS3nxJUKV3oG5d47+uGDO8Gg6v7R1L
         4olQ==
X-Forwarded-Encrypted: i=1; AL+hErFuWepjSAN9Rxj9+K2T/wLDeey4nhN2lf2qcDm/zBGVXg57INJg8eUcAsG+LctnXceKN5qvxnLn15ThhCLP3eY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/G7JGeXQGQLnOpDlwGV/tgEcRj+9MqrTdGlyQ7lf4IDHKJ6Wzc
	Qh71P8usO+gUJMnzJJEDoRqLSdecpcR3OL3ENP5tSL7kMDMQT0Fupcse
X-Gm-Gg: AZFdTZfjBSJ8Nv5xYpPI9AuKKs8H43xPyti4F5EyaxQvjKK28rLTOMRI6UdLnP5R/fV
	DqfWDVPUpm1yDwljN0nBxM2AHZp5GcNuCMZHnlub5BgehqL1FOq8Lm0H43/EC8cMWtn25o4c6vq
	YXz7tRUoPnBRTOWFPUusukPXQDk/fXi+1V72bdfctDhBwP36FveI4MX+O5ttXVMpnBfSV8K5oUk
	wTmlzaexMtkuNSiaWi7SjOfnW9Foc46rJt069hfO3uaL/9yxFkEOiBAEY8S9wlpqQ3T65QUEUPE
	nHFeaoaDzPk/C/OlzUxYlKO8hNLHVtaam/8AZ9IT6JVrbZsl6ATWzRd7QAR4jArehav8xNDWLt4
	n//X1yoeS7LeFTp1K/bbMhpLlNTz4+SNtSd1bYEaWEtYvMnG2XzdZuhL2iQ1Q7KfF9MWKl9S983
	NLnPhiXkkH8BEpJMjoBFwFW4XwdL+xyqnjkoA6ZjfzQDduvbBDyzhW3ue3aoQvGsdM/+i1fy3hx
	fH9JNoserpL/v0IOkAoGVG5nybqaEd68chzOm3SIWLqBash3ETFykkyuFQTPGc26YZQtAHzmNLl
	AhLySpbc1r5tEr6Q/hv3WCNZ4eZcJOrxpAKBechXZQmB5dbk4q1TUmG4yYQZDweKiCGSUFHYOac
	LN1l7v0V8hbOTZh8dYPm3xX6c4wkPNaXLmP+edtA80v6kWmx7cB5zPFKnJJUQoA==
X-Received: by 2002:a05:6a21:8216:b0:425:f153:f9f4 with SMTP id adf61e73a8af0-425f1540ae0mr2150867637.92.1797272830855;
        Mon, 14 Dec 2026 10:27:10 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:10 -0800 (PST)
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
Subject: Re: [PATCH v3 1/3] mm/damon/tests/core-kunit: drop
 apply_scheme()-internal filter tests
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:21:35 +1100
Message-Id: <179727249513.36.14550889476002583128.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Brendan Higgins <brendan.higgins@linux.dev>, damon@lists.linux.dev, 
 David Gow <davidgow@davidgow.net>, 
 Donggeun Yoo <donggeunyoo.kernel@gmail.com>, 
 Jaeyeon Lee <jaeyeon.lee.dev@gmail.com>, 
 Jason Angelov <jasonangelov@ucla.edu>, 
 Jiayuan Chen <jiayuan.chen@shopee.com>, 
 Karl Mehltretter <kmehltretter@gmail.com>, kunit-dev@googlegroups.com, 
 Kunwu Chan <kunwu.chan@gmail.com>, Lian Wang <lianux.mm@gmail.com>, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 Mattathias Pinchover <mattathias.pinchover@uber.com>, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shu Anzai <shu17az@gmail.com>
In-Reply-To: <20261204234637.93274-2-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
 <20261204234637.93274-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Fri, 04 Dec 2026 15:46:33 -0800 SJ Park wrote:

> Those are testing core filter functionality in damos_apply_scheme(),
> only because the filters are applied in damos_apply_scheme().

Makes sense to me. Glad to add more cases :)

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
