Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272859;
	b=B/u4L9bWhDPtleizoD8cEj6Aemq+le33a/VEP4PoppTppIEKr8JLnSi6To4Mjhu6oiez
	 E1oF8P727iPk/Q1NZwqD6fZuBx3mPE2rRcm+iG2LYuMzBiksMfQl6p2fAYB0GQxt7ZUQS
	 7br6Y0v4eH77uGs1AFqIZg/BPB1THrJ5tj8uPL+TihRYiMVcuUrsjjgWTHgGr3ugTW0VP
	 K1nqKznFKPLVXYONdb+Igbyd62Kb2y+isJfxkDgxcJUOBkWXM3iVjFfuUZ8AqLpHbZ04H
	 ASFvUanhKhED72LEMnRSMQestbbyo7yawVbMEBM7hkU1L/V6VkrhoJ7jTzBhqS1NzFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=DWiIscwh8HoiUKNnh0DRG488kz8ooS+ELQMyipWaYE4=;
	b=S+wq4h5buXIhBusYPJn6tRE12EK6jF/nLjGlkZSK2xqj2eRAUablM/DfYu/a4oi+A4B2
	 td7xNXRE+eGqyWDUJr1kXUEUUaKxHUSwI3LbAt8d8/c5gZhvCyFRIrTBLmdz866OlgELd
	 4mY5dYPlNw1h2cBT+jQob+aTCht/VUPt4tNBaanJJ2djBjCruwsBAFkuOkL60bbCpNffU
	 2YfzhAm0zX9s6HQzvg5X7KTD1uY9oMQV+m2M1LPayY7lrPXTjKJJLWOJTdiMI+kuI4GPt
	 50MyniNsG1r8f4FYwfKueJKOA2O7aBC8fk+JgShNXKecUfkEPek0B/O0cFRZf2mvOww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCF1mCNM;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA1E606A31F
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA1E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCF1mCNM
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2efb7c0225bso7630945ad.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:27:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272858; x=1797877658; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DWiIscwh8HoiUKNnh0DRG488kz8ooS+ELQMyipWaYE4=;
        b=tCF1mCNMlYbSzZjmmFvrbPdFGcM4f/H7cpmPlewB9DJNQivdOIutvuA9df3PCKUaS6
         L6mPy1DZuj6LotrB4/McMwEG5DeFMybPvKbNl6/cqXFO3s5MNWgd7bkSqoR6d42LE44e
         ku/H1jXHlA3BGsp2XVj52jWryDmQBlWXg+0373Xw5J2/hZPVPbEhnEezNcNeaJS+Gbp8
         Npm9hKQ1//BbXCtpCHK0bc9RgQRxvFhcezIWbLFeSA4XMOOL2BIvtHnTkUt1pzVMqIJP
         VKUx96QkniWrmSU+SHKXs3Ne2ffSSp+bElT9dThy67OxYhngVuciK8YLETr4TujGuS1F
         VdaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272858; x=1797877658;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DWiIscwh8HoiUKNnh0DRG488kz8ooS+ELQMyipWaYE4=;
        b=JPMWkhztzGlkj7YIYPiuYCL/R0Pc1RJtzma1eTnjBvJlgW2HfqtEN9wYMi30CNLvIN
         fdUKzQi1by+FiXUpRerK/ExN5rQ5OG0zMItEm19SgPUtAaZWbTjD3vC12Dt3pYmYu0wa
         tosUttJanbcTwCTN6rLRtDJ+6Vha6mOIJJBL8ZTeFPbqSfdRMr0c38IAqnHQvx3FPvHR
         kha9FuIRk6QBNCga7CGLFywZVKJvDdZDngG18Oq7XuzneoaTsApe9ICOGXdEqlTnTxnM
         YlptHwvpq6AycXUOki/Gykxm4aYHCdRwHXMDA3cOJIWUgy934vJOhtUPx3Zwsnq0KSff
         KSdw==
X-Forwarded-Encrypted: i=1; AL+hErH6EbYHDFowvPgA56kBQY4bb7UYj4L2PEzyQoG6TMnSB8C4lZnXhfj8MMiNgHPaJbigwic/Ih8wMN+6RXqzmPs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZVerjrZyOw8I+r4JmZS48yWnwNmvkjLS9xda/Qle3OiCi1Quo
	XQglLVWRo4L2cRS/t6cMZWcJrsbe4q2fzDKVSKT1HYS0rDLTBgQSrc4M
X-Gm-Gg: AZFdTZfIlByXih6XahP7dApnhRN0nnb/YFcnxfQMrEy07VmaU/f8r1gCN8UtL0YKgRM
	G0Nn9ootq2WKGsok9Jk/Q8wbpFYYgUs3sleYkPGi/09fRmKtDNBax+GDPQ/ftnEZ5m3dpKiH0NH
	Qt3eOBPTMGRLVPUU0cZqPLtGnfWUd5n+D8atjACwoEhew92Oe21PJu7Y11rTFM9DuHO7a8fRXlQ
	4Kix8LNyR8EuxDGxP2hHc517FxMFiQdz4/yVBYHe5wanD8LHBG8+3pV9eGnfU2m8kRV2667vYpX
	FMW7T6BwWI4Oc7qawhbG7bRGGqcF+oKI8d2CR0/N/JoJ9HdUvYTG3WLP1fKYa/bUUWdGvZntVqo
	fQ+8p7TgM2g0xH5UfKUC4DDgStbyYXPPlKsXrbWps+aE9jOzoRW6orLriOkXUDHjgZlBhNrYAOM
	CV+r1aiCJ7tZR+YOQpfezjHE1NOBat4C0q9UZK/Ze4QtpzZsRXdkoKeZ2t+PhnmOFpFD7pKRoZA
	1slsgbYQNxN63K8jw1E905/NNw0fj83HxH3f8D31ymBpqChabAWIZmYTr5mQ/C5Nagce86oiloN
	Udm+IG7t/Oqf83EgAk87I9qIzM6yNWZdGc2f4pF9Xgl5eapeZHWvIf+R4YTf5Rhi0noqdwohVyV
	jQ/DUXqBliMXUCJEA+oq12XJXmZKN2V8oqLrjvQ2tsDeSnrn63Ek5I3Q2RLYYNw==
X-Received: by 2002:a05:6a21:2c03:b0:425:6871:4846 with SMTP id adf61e73a8af0-4268b424a07mr674750637.28.1797272857972;
        Mon, 14 Dec 2026 10:27:37 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:37 -0800 (PST)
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
Subject: Re: [PATCH v3 3/3] mm/damon/api: clarify node_eligible_mem_bp is
 access pattern-eligible
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:09 +1100
Message-Id: <179727156959.105.12170670520961034462.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Brendan Higgins <brendan.higgins@linux.dev>, damon@lists.linux.dev, 
 David Gow <davidgow@davidgow.net>, kunit-dev@googlegroups.com, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev
In-Reply-To: <20261204234637.93274-4-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
 <20261204234637.93274-4-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Fri, 04 Dec 2026 15:46:35 -0800 SJ Park wrote:

> The node_eligible_mem_bp is for memory that is eligible by the
> damos_access_pattern.  It doesn’t count DAMOS core filters.

Thanks for clarifying this.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
