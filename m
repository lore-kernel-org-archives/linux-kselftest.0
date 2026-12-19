Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797698536;
	b=GCJQy+2kYCSr+soplMij/JicQsB7d0mUluSbZjo+wCXg2cDMhuUD+r0N2Gw7I3gWE+PY
	 fw3mNcU1TwHKgB+Mdndj+mKmLEJ2E2YIuVCYYyC+8tepwIEmqQSwmoJM8Sf5lWV5O3gyi
	 o8tNM0yVa8ahy00iieVjmIjgHLzcRiwE0+991qAK+XwDU0vQp4I+PljWk00SA7Fe8YWAF
	 DtPZXvswwawcCB08Q+GzA0gC6o2tzkotM4ra9MylvGAjwk0pcIZZeIEHAwqVD8LZvSbnA
	 EKEYMd8pKIz6LS82YQh+8EccvWl5AYDYdObzMpUyvUBn3s8UseNxPShGW6SkBZ2P46A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=tN6xu6ArEhN7QlB9mYhucnY5DqCYe47tpIEL81jiwzo=;
	b=d1wH2y2NQ9P6bUZaKTBD57JDCZ34/BmArgs3km1SAPWUMNBLnH3gHvOPFEeE2L1bNAJG
	 G3YRM0hBXj3d1IrStl2yrSltCG8eEo9kvl3pFdvAw+A1DQQLMTNA6cLwFXvXpbHghZNN+
	 aTbC4maKojCDtFgupKMegdXRj4y2UTkuTwXksLt+d3Q9vTePHTVKq8Q66Hb+cAMec57/9
	 lh8R9a+16X/IBz1o1Qga4DeBepB0IXzBkAWpcL2IYF9oxRRFAU3KjZ13AeY6pQnfa/s3Z
	 1FmUztjEViAc6cDeP2G+78CdS3DVf6bPTQxDVHORnAZBilyHbt0w6rcRfRq7diUAd2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GPN8Ffb3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.73
Received: from mail-wr2-f9.google.com (mail-wr2-f9.google.com [74.125.225.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F247606A332
	for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 16:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F247606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GPN8Ffb3
Received: by mail-wr2-f9.google.com with SMTP id ffacd0b85a97d-4ef8289ab98so26514f8f.0
        for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 08:42:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797698534; cv=none;
        d=google.com; s=arc-20260327;
        b=lKdlFy/iUUSvUdzJrNIghNk48LCgXthEJZaLsE1x0D7yt4nVIs0VU4zipzVe1XDeMI
         PuK0Rou4alinhSpm0aruITQJqPP06zgqtiD+38aRUJB+7m6RKNI7lsp0dmPMcAQGD7Sg
         s4cKJYBe7H4k08VK0qN/GUU2gqAaip0yDV38XIhkhDGdLm+faSh8hm9DEPm8p4pi59rR
         7TTBlH34KwV6jNZhwKJzo+c2kAzlIu9mp7whHUNELGYruws4O7tuhiSbSZ1djMv48fEo
         8C8hZII0wUOJJTptrWp2OOIqk4Vz5BD67ulWIM4K/WzdzcK6n3xL917erwNLKlhcmc/f
         Rv6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tN6xu6ArEhN7QlB9mYhucnY5DqCYe47tpIEL81jiwzo=;
        fh=Ej3JtXUCRNZHqO7/3J+tN4JdJTVaFhphnuQkOjx/cgA=;
        b=r+EnjbpR6nAe2G91lNC3CkuWxclM703YtY70nDPAzhKwb6COqrg51kr/7sl9chY2uu
         wM5JEXtjNNoAWVWgBxgKdaSxfvNESeVBupj7DZy7m6HMvR7vMoOwDS6ANipgAPjYb8Va
         dErmKbngVQt+OMdZPIiArN8uOxErxX11XkVoLDPaUi804rqOs253whAssmMOS9nsQApB
         ncDkKWo794DPZ58lJjCMcf0uQp9/UI/lm3Wdxdk22yt+ON3hfdaIZmYUcR5uutHCwBam
         l1UWNW6oUowYgGkx6jyhLAZNiBXhrEgo8UaKHQI0QIFsawyp/BpkqG1Bb7MfJiVJinoz
         pCkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698534; x=1798303334; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tN6xu6ArEhN7QlB9mYhucnY5DqCYe47tpIEL81jiwzo=;
        b=GPN8Ffb3Lhe4ZuOc5XXdDahhF7nPrBfIpRszhl2ma2C2X6M0KbzJeHPSKPrJAOVpRC
         XYgAxqauUOxY1eOun3oZerAAsVC4axDsuv+a6E7XmibdSuWrHcUJNPhx1/xWkrVjcha+
         jzGrw0xZVHAM/Ckfr9SdRolpnW/Oz+3iSZEUB0T+CYkqVn7WOQK7LGL8SXqrFQTF93om
         mMoizLgmqsX18q4Ob92rioDNMQMD9IWjE4zhW2jsiTPBXGLS23SeSRAcyewLV8uaCrPD
         LnpX1R29zgQ4LmEQPQbcRPiJECYHkqnIMkrvgPK6Z0SPzhdnFyCnqcvnLQamwUe5pfD5
         Iu7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698534; x=1798303334;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tN6xu6ArEhN7QlB9mYhucnY5DqCYe47tpIEL81jiwzo=;
        b=BPDVEpNpZn2j4LD1lP/UgouM9Vzke66ifsyQ+ZHXTWJjt/8o2snlr80uoTBu6FdZW7
         /2otJSVIl50naA1dQUiHPt5q5GUwljIj87DOmaCHTgiFl7/qv+s1WF+iVloKB8ef7Bhj
         +bnS9hYgxGOOeH1CUkgfG6xrXxI0J0ra59RvH+2lOewhHnb1+rS/Eki++rNOMaqRfOmp
         H0gBI17VZ89TS8LW9LcL+zms+yXZlEWfAK9T3Z3js2JKLEGWXHoQZ59ni2hC85zdR3Sd
         qWagz6uoDAxdJLLfkllNHDva2+UXk0JDQ1hoM8fJOncRXQjro29CXIqBQxX0AhL567Xk
         I/ww==
X-Forwarded-Encrypted: i=1; AL+hErGx1mLflOdBZYaSzfDi4/5r1klACUPqxUWmA2r41yagdegknOWHtH7FBoKseCypfsAj2EUTBKr86YJqypibKs0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNblfyDEnMxy58O5Hth/1DzxAe/EBkb+bRNzeDJz1DtCK1Laff
	+w2U9bxYOmsCR4k1yR7xD8bH38+XlAEL2m+8qjYUj9vr67grAm8E+VgSbcDQ8C+poygCo6L8b8p
	re+yEXTXDGW7ZhvFQyCRfWH2deAPR2xA=
X-Gm-Gg: AZFdTZdpxYK3rj5LML5J0pexSisHQF8DzVYwl9bN913USjDplRyJcz+OkLG9wvdm5UJ
	InIHLySSJDFhsnVvDCm9rBJjOHLujgo0f02STcgojFS0BIFjFe2yBm7h77etilyCzbNvsAeWsWI
	0ChZbkO2cbSj8mALRjKde3OL7jCAO4AIdYfjyQD5MO3eDOZ9xJ+E/VItTue2xBvhuIE+FXP8N/B
	uaUdDL26y6p22djfWID8Of8gwQbIrK3zK6d38l9r5Sp4lLzevJTGul2cLM22f3FheqW4rJr8k53
	IvywlfMvW3tdP+0J1vYaG32JLgPx9uC48skUAWeMuGKhkCuQgFYnudrvXNpyeOcctcGG5CCDiTL
	QWawJwqPtB7rVdVOh4KSLRZOOVy67P7gHB36yGkAZimRF6KRx6N83D7ZJYcOwg2ozdcn8OBVsUp
	l4B+TLAFBWV0KWcmlcOJG4bTA1O7OyNQDnl5RyJZwi7O29yARluXiJUeAt6vH5XiUSfdTC7tAjt
	ix3QxnOdvCZnRkbJlruGIomvaXfQx5as/vLiA==
X-Received: by 2002:a5d:6f18:0:b0:4bf:2f54:8389 with SMTP id
 ffacd0b85a97d-4eee1322fe5mr3770326f8f.9.1797698534412; Sat, 19 Dec 2026
 08:42:14 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219160616.2099464-1-m202672221@hust.edu.cn>
In-Reply-To: <20261219160616.2099464-1-m202672221@hust.edu.cn>
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Date: Sat, 19 Dec 2026 17:41:38 +0100
X-Gm-Features: Aa3M54pc-DAKIm0G3S2c7fSe0AKulPBwKsyQMvki1HXt5SkUPWOipUrpObpWu1o
Message-ID: <CAP01T764PDbqkHHAy+3H_mcn9Jnbrc5KS4yCGbxk=fU387SL0g@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 0/2] Free BPF graph roots without taking the
 object lock
To: Quan Sun <m202672221@hust.edu.cn>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 19 Dec 2026 at 17:06, Quan Sun <m202672221@hust.edu.cn> wrote:
>
> BPF list heads and rbtree roots can use a resilient spin lock, but
> bpf_obj_free_fields() looks for a regular spin lock when it frees them.
> If the object has only a resilient lock, cleanup skips both roots. The
> containers leak their references, and nodes that survive teardown still
> point to their old owners.
>
> Patch 1 drains both containers without taking the lock once BPF programs
> can no longer access the roots. Patch 2 adds a selftest that inserts a
> surviving node into a new list and rbtree.
>
> ---
> Changes in v4:
> - Split the selftest into a separate patch (Kumar Kartikeya Dwivedi)
> - Link to v3: https://patch.msgid.link/20261218105201.1446236-1-m202672221@hust.edu.cn
>
> Quan Sun (2):
>   bpf: Free graph roots without taking the object lock
>   selftests/bpf: Test graph root teardown with a resilient spin lock
>

It appears that this time, you forgot to send the actual patches. I
only see the cover letter on the list.
