Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272800;
	b=ZlFHdSxxc8PM7Bj4XeyQtETkAKbLrbbFndT9ogUhOIrDCf6qGsZ4HlOSfGHmeV/OC35R
	 QvHZJ2UY3n5xVTCrSmzOsmKu5oMeq6nYzkqWUvVKFvYT6ayn3YwSYWTbKuSotZTUfvNq8
	 ZVpVa8+ydI4ETKOLmmUXqqunjp5mNRddVuDSr/7ocRJVuzXMJfX5Pz+0hSb/V8kksrKX1
	 N71DWx0IHp49X+GvWOJgP0LV98t4Vc99MPlcvL7B+WItkg05RhxnPZeom7zrWSPcGqrh3
	 WkFn9SyZkoqlJiqDce3NSLL3MeAivOGQac1Rdqm0WjuggTHr6/8a+Kq2hTBiAG9Vtqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=KZwI8y/CnBt3BfOw3yIXxCV6vFf/EX2t8OyVcWB+qZs=;
	b=vV4+uSvcqzZe86XDTu8Ki2u4SVR6QfwjnBeeu7fspSY+89xKXF4iQo2yjNvE+/lUhDfU
	 B+SXM4yOKFvsNCHVBQBP18zId78EuaTpfw3rXVLGDW5QKiv+SARI0wCK32XFyoM29VH7Y
	 zc9QCqP+OA3YLq0wtWXD3hE5s22TQpljbr2Y85TF/tHlWARNM2UYa5FhE67xZuIcokWO8
	 7Il0BoQx93vddZEe42VIXD5HR+KceAstk8OVYFZq+/PsDiyjIL+71P+imk0vGHq22uD9E
	 eRu7BnwX0ZdoeubOuHmwhP9E13soiE/RvTrvort1uazQ6xnBTJg8hyxiQb9ENVL0dpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMGVeqK7;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F3D606A31F
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F3D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMGVeqK7
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1b17ce7a2so547245a12.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272799; x=1797877599; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KZwI8y/CnBt3BfOw3yIXxCV6vFf/EX2t8OyVcWB+qZs=;
        b=PMGVeqK7Twa3suis6jCzcwoci0sfmgNQGJF0X8XAHpONrlcmREbuJKlmlxw0ODhxpd
         yEM+QznE3xf0dl6FuR4ta7N453lyUUjNRFXuiVyNZBnrA2ETNP7b+3fdjHSThHRa9LAN
         j1T4EgjKyOy/124Aj2obqes1caqnQhzetITnA2Lu8W5AmU4mbYWwk03JXc2jtVvGBqYA
         QpFhCtmwzgpHIQhVS7AXJ9RNLwF8mqiVUq35eRwCirgbDfue/jeD+vgw+N1g6J1+CyAU
         DY+1vMqnLi7u201aiOshl9pFaLWNb+1mPeGgHokE3QdXz0YpncyYW8rsuWYQY04EhJ6Q
         l5Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272799; x=1797877599;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZwI8y/CnBt3BfOw3yIXxCV6vFf/EX2t8OyVcWB+qZs=;
        b=GnBHQry5/r8YXFpKwcIvTkN+3AYKeXTWAGLIHVHr8sXDOqwhKaG6gGfZ2fgQii0PYX
         9zMIA4Vzq+1nEHcFYly3PdcvQOROWxMwyhHCdquImqNyShNVSMVqjzQsoxkm6xEvYNyH
         uQI2SO/HqP4I/tNW5K2ueVveQ8GkzsiYlrj5QfqmORodRSPx+mq8WFtvnOsnzEFHoy31
         f9q4CQdDBpai4n0I3xVjXNyO+izFMQtZCynq3pJ36INlwHt3heNfNddlVDwWQhALceU8
         F5rfWHMUl4Px9y/uiYG61qKg93bVPSLgDSgZWyMjA0KaW4330s73imnspEOGs7FrNUdg
         +mlg==
X-Forwarded-Encrypted: i=1; AL+hErGoqRacjCbeebu018xnZoJy0oOMF+IwOXFJ+xJDU7U8aLa+ctvTAoIgb6NFAq9SF6jydeKVZydAE6rjbrON6P4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hzff7wVM+s5eqAkgAoEb9pGmh4QHOZC+GNVqV4WI5KqUZPMmx
	sBaaB24jfxIuVeKXgNdHDWfQFGODyV2m3vhyKLGZDjs1Nc8Yh5ihBQGw
X-Gm-Gg: AZFdTZcjlL36MGS9yflF7+aaVNxU9llb8dgH/uqSAUr5tqo7vtERWemJCXG+n0dVtEw
	mdw+EwtswiilZcQ5rJcismBsfvZ0LfFrMi7zFfKrJ9DgM8n4OSOnoSR1o1cJCpzMhtmS2tjY4iX
	Zbqzg/k4w6hciZyDC2az6Guw7hiFhPcbhWQSvl57Y7Q5kCHTva4ISIFEc/7W/KvwW3Q0Eo8aU9Z
	+5Fwsih1mC2xMUfIN+qL+70GZLTNkS9gMN1apDLle6hbd+z+GZv95rSwpKbi9LY7zDdEa7t+t3F
	qYMJMSAVQS8o8L9MzjswuteCk46NWmcc9gMqLzqfBX8DrSqwFnBagNP98UP55CYfgbWaMR2DLX4
	wvmeEUVYiQambFoeOIvcuThClpQQwRYP7X7LE48zmnAbjcaGFRd53kIM98i0qeH4arkZcgbkguB
	dKXQqRBUIjs2QqscbqxII+sve525rQAr0l6h4gzbe11M5ptAiXMUzH9DrvXGlJ1FWSLJRNn7lH8
	PQNKPaAa2tWYQfOLdNsyOL9RRe4ffAKdVcA9AcpiGHoMpnBB+x5y5mmh6PgSEZ4uTLdOrdd0FGR
	RrpdsV6LW0OXcIq3338Uw8H9F+0/YlosVG0MqFEPEypMBbEbFPW2NlZyvgSk08EQAER98zud1Zr
	YnFGVpppvs5MIs78KIdGO7LlDCFMsekAjPDU+1aXGxQeX+vQsMLMfA27NuGUXO2tt/rM1T2xNch
	y99D2f/j4=
X-Received: by 2002:a05:6a20:c902:b0:423:fc03:6a35 with SMTP id adf61e73a8af0-423fc03723emr5006137637.85.1797272799015;
        Mon, 14 Dec 2026 10:26:39 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:26:38 -0800 (PST)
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
Subject: Re: [PATCH v2 1/2] selftests/damon/_damon_sysfs: support 32-bit
 systems for size range
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:08 +1100
Message-Id: <179727156848.89.11423796210870872997.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261214081531.501398-2-lienze@kylinos.cn>
References: <20261214081531.501398-1-lienze@kylinos.cn>
 <20261214081531.501398-2-lienze@kylinos.cn>
X-Mailer: b4 0.16.0

Hi Enze,

On Mon, 14 Dec 2026 16:15:30 +0800 Enze Li wrote:

> Set the default to ULONG_MAX instead.  This keeps the old behavior on
> 64-bit systems and lets the tests run on 32-bit systems.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
