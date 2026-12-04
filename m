Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362967;
	b=YQtwmNlqSvUmFaIixwA68WrdZBpT4AipHXoVxcT9mvWgUdlvkH53IHkx9I6i8o940b+v
	 B6s5embWd4CO9n24Jo3Fgfu8dr2AY8ITd006MKVvBZzbWivAulJwJUqrqc909LJlDAsox
	 n8+tHOGCUa+GE/u9hxZpG9jHRiGANRk5dkxSUFH9kWWDgxYGYXv5VX7U+WovpYa96QbfB
	 yRNSTS+I5YoDnVXIfjktXE2qLjyhjI0jG0iM5eWtgJv6hQPvx8iF6jxRGMfb0apbtz8zd
	 lhiNk/us9EXVplcfTIg5oK8jU1ZAg3DRxaOYTzC4WLF4lB78zk9X79+oMCbM4AYLktQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=dbkfbcRLtN8elQQWaRNH/HFlrn1XlZWVjivQLQYG8KI=;
	b=xPtIzt5MoVpsueMp+JFx580ygcCXIPdCjdEsvSOC0TrUAp4QAvDlA2jG/yr9dhHMw2nx
	 jF/WVLJAQmxd2HJ6wNFs865ewqqKonAIEZy2vNazq172/yqChbB46x0ASFAqylEXk1WRA
	 M6rX0J/VpQr+eaLwK+SyxoThkN0eyskrdplEBHLBPnBUiYau+EoKpp985elu3QGRLbIcX
	 yRGkRpH2BTewxCko2QRxhp+jzkj671rczIw+PV0fsvgcaAnaUUz0viHzkEv88kPACqwYT
	 8oDyar0Cj3sjf+i0E7tKq5LY89mFN5eh/hKOJQ78MZS+ZMcEB4vz+517harToHkGmJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBncqc5i;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC10606A332
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 05:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC10606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBncqc5i
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f0c72f9a1fso2028865ad.1
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 21:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796362966; x=1796967766; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dbkfbcRLtN8elQQWaRNH/HFlrn1XlZWVjivQLQYG8KI=;
        b=bBncqc5ieNCjP2+Bj08fRyy/L4WxZZWlq5G+mI6WxdwDkYfmy1O7NazFLtV4tpxLTn
         wirMEsRrBOkmbbqPAK3acYhZlFPYnxMoBfX3Pr+t287kM1etxRi3to1CbYAOD5hS+pbR
         QVcZ611L1RN3HG5VOENjwBnMHJtfjmm040xAuMnEOox9mswtw+xu/1Lw3AZKjrVRt9J9
         jxIgc0oec/jECxyFTRnjTeoSC+hKuHsUF9MpyWwsSa9u+KM2eGk8mmDxMrq38SEYajII
         BN1fZr8izJJg2WrjO4gCvFuzbNI73/Qwli98uAWoa9JNk07WungjsuS3kq7uH5UCW1fW
         IYbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796362966; x=1796967766;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dbkfbcRLtN8elQQWaRNH/HFlrn1XlZWVjivQLQYG8KI=;
        b=ao7Ce3LAAhqITt72W2vDQzuCNTSEXIG4fmOLkZT4/+pyQr6erocOl50sK5CBLQV5P2
         i9QT+yl/BPHPRWY9BCCNkZ7YejJXZaNX7foRnXd9Z0yR8qCbdt7N4EMiPqYXyaUI4s9K
         Pi6pGLHYfd2yEcFR7NU3m//nAhmPCK9CXTrAAyk/ryXxHPQBQBhxA6lUoK5UP8n+xVVg
         WcYX55bp1Jr1ebw/kQzSvCmAIQmuPHoGE+R+bP8eJGcsVCPdG9+iK0r9S7nkFwg31C/6
         4pOcyNUoC8fpfE1CFI1HyDlAAznj9tKl//FSgYJ+0uQ+eHRcES/4Enzli+kZ0GU3P9qs
         9UkQ==
X-Forwarded-Encrypted: i=1; AL+hErGr+QLhnYJJGlL8BF5UGjnNIGlFQJYNvbfQTdtGU2qXp7GDp38GjVmLWJe1UOlfVtfbfSWfdbqqqzhI4UIu03I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BKsiMEmqFpSfjdLjWNlfhv0g1G7swktcHYO2kUKDt/cqLb5uQ
	C/3tP/+5usgOe7SZ7PRAgowFNGPwcWdoJMnMDxncnAggdczNRuX0FIr1
X-Gm-Gg: AZFdTZfkDuMrlpT7Dbw8HutRmIsTjAEJExwuTbnUvcunlt/T9fjgGhrPsoME7RQcZU8
	m9brX+EYjf+Cjn6yRxgVe3WfeqRRlse6LzpDOA4yrDs5CTO4fNnRY1d1nETWcFdelwwyCKCVpCE
	8IFmmphdCRvQFhBCXjbcskZjtDDZc5hsGtF1YScsUhrsHrdhvBPxGbTV73CSXBGkzkxzZ/ER2tT
	jDh+PLyht7wt14s+VEuuF3t3wozCikX6baS3qDj7CWbq3iATGzsFz8DYcgPgucAad7D/OaJynnu
	u9XYlH7cr6vkJvFJY3v3PCecZnki2KU3QEwBtMFjk0BCLVf07ykcU7y4GMl/l64sehjhrgb2+Uc
	/XZFTixoCbuAdxAkeGRes0l6tkgQQhl94CWYn7Y3PT/3uJAU/yQFoRvhw7m1tsFlToxHtFKR7EM
	wGKBVwLoIGarZ9HT31y8Ri2SXhDRyQEhR7r9k4ZzI87cfal7+JKel3v+xNi0VqoQBRp4AIn/KCV
	+eW10rONpViYmbK52VeN6fRKwPE548xorLFRwe5aia0HahDapshkrWBhn/ToM7TbsFpTiRmTDQ0
	BExAHcvD/4ckCAXjunMVNtw5BmzZxYAU+85h6TvIRBcue5oxKP6D4eJEd97FShlb0gHKgxKoW6Q
	MVAW1kibchLR3N9ErFKKH/9TjTz1/kZxYeHNKeMNHiUyT6DJXr2bR7hklmXJ+hBy/D91S7VjFVJ
	tJFnCWnds=
X-Received: by 2002:a17:903:b0d:b0:2ef:e9df:2422 with SMTP id d9443c01a7336-2f1ba135b13mr7959365ad.16.1796362966210;
        Thu, 03 Dec 2026 21:42:46 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fac23sm5103865ad.18.2026.12.03.21.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:42:45 -0800 (PST)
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
Subject: Re: [PATCH 1/3] kunit: fix filter attribute list parsing with a
 trailing comma
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 04 Dec 2026 16:27:45 +1100
Message-Id: <179636206550.104445.10131957748933240133.b4-reply@b4>
To: Miao Tianzhong <3514767322@qq.com>
Cc: brendan.higgins@linux.dev, david@davidgow.net, 
 kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, raemoar63@gmail.com, 
 stable@vger.kernel.org
In-Reply-To: <tencent_5C7E208CED5F5B5205B8CBB14C4DD113F805@qq.com>
References: <cover.1796351229.git.3514767322@qq.com>
 <tencent_5C7E208CED5F5B5205B8CBB14C4DD113F805@qq.com>
X-Mailer: b4 0.16.0

Hi Tianzhong,

On Fri, 04 Dec 2026 10:57:20 +0800 Miao Tianzhong wrote:

> kunit.filter_attr= takes a comma separated list of attribute filters.

The parameter is kunit.filter=, same in the cover letter.

> Cc: stable@vger.kernel.org

Applying the same filter twice gives the same result, so this probably
doesn't need stable.

> +		else
> +			input = NULL;

kunit_filter_suites() keeps parsing after an error, so kunit.filter=speed,=
now passes NULL to kunit_next_attr_filter() and panics. It returned -EINVAL
before. Maybe stop that loop on the first error?

Thanks,
Aveline Noir
