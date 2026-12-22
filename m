Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959318;
	b=YV8uINq4xtVh6FTpf14Gni3UaBTlk0E9B4z8T9HKFZ6SisN8Ll2dBlQKQdg7CqucQDQh
	 gpScjkM4LdAGkNxiqmR3weRSA4pfPjSxKK5WDg9+6BaJwarTVlhMNqbtmIzVrwEJYmwGY
	 UNw52issfBNF7lie07U3yOJOGXRfabldpWXmgYI2CWqD53YGX0C9ZqbutYPU7KmwryDyy
	 5GxhKQ7Lp9Lta/RemLmfjd9Pu1SiVJkpE+UT1cY4DKFab4HCZSyVchpVL78gNkRLWpFJg
	 K/yzKSsdIEj8CJfFdx7h+DnApNzQ1OVmnFkoRgF7xONhIWWicRRp3l9EclC50lN0GXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=fgulhRmH7Sh1LAs4xxEUp2dJDmY+yO8LSWRQcPwXejI=;
	b=WAksB19eBuCnJPlNhYe/oRUHnnYXnUQ4OvFmXdLx/rCpfdF/1cG2Jdox0ld91C7qn1KW
	 T8wcv98uovHaWYRrJKpQArqy25CpCC4Am92eWkgfWn8z6oWVNfuHRCz9zNLNwjDCHjAj1
	 gsi/IUlSjUnQbfU7lXz8GQcKxWpsQT+H4+bgsk5OjNjiGzpM+YcOIEq323MkztAngAXZw
	 5X56aGJNYrexkwJS71joGYHJ9qHR3AE5bvP10MVXUIbbqpyfh4zgH8IS+ln5I7/+WMPho
	 STHMsBQyQVrRAGcJJNmwpKqPwOKc7a6kOYIguWsngY28H+dTr301AhDW7G8R5CFbtsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXov8sxH;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0D1606A334
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 17:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA0D1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXov8sxH
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-49d05d51553so7795315e9.2
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 09:08:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797959316; x=1798564116; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fgulhRmH7Sh1LAs4xxEUp2dJDmY+yO8LSWRQcPwXejI=;
        b=GXov8sxHUImM3n8TZFVagFQCudUr82bEH3v9R8siGHTPzcFeFx9AJ9CuQrkctIgiTJ
         qIfAEFwHZClSDQohTwiLdIeQxc4uHHrq0omYjWH894/2nvaXg5VFOeKJ8g9EUw4jK4Vk
         0aBTDSd7+lifD4NEBIgizLEgav3qnBDn3xvo3AIe03DJ34cdOVzkA72BPkZJL4dVUOHt
         1BceIQSyIY+dokWSPnwxE5uA9NY2/nErv6drnk/REGBZnEKiPMgnECU1Klt7/iO7WVDw
         HoqgRyxlcz5ASrsaVvPdvmSb5wfahA3iXwE4tRN84jxIpRyCYtyovkECtH75n6WmwTm/
         CGYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959316; x=1798564116;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fgulhRmH7Sh1LAs4xxEUp2dJDmY+yO8LSWRQcPwXejI=;
        b=df534OcHBTpmZ3Aw+5jGLVknYOISfXPZAiDjAcgBICDPuFD6GXPTyKZzY5owZdOU/T
         9aDNc1BFy+x2jQSiBNAAbfpcXNGl6L8UFph+S0eREOzUZhrGyPzkyc8m31TyOIOLnkw4
         JjGrv5LZx43qSL9B/S0YOJ4j2NvObQE7qMdAXrLtW1+LBsXu3q4IMW1AYmQZ/skXe6CA
         OjTnyBNdjsvDBlJHWyjVMGJw+PnOhaTk0nrGcUdIRGOs3UGyhEW1y8+iUIdLDtWTxGk0
         YPSkRwP5rIiBTXwo7HiRdWzwk3bZNjQ9c8s12dIuDvOyOwDo/AZrbOMTTaQDAto/36t+
         7AdQ==
X-Forwarded-Encrypted: i=1; AL+hErEaGtUeMjIAw223gpwlMS+vjyAWXadIICO/dsyzZ3eSc1NDfvmEHOgE6P/6Kitbw3lrlDz0Al7amd5EF0Rv+kg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ27Met1whmEoyeXFWwjQOOmLGrWuKkX7v3idu/UdoBerH1J/V
	bNutZmClIsSYYzIFLLnCyBqBBbZ8gk87lV/ey6YhRq6LrUdZh1S4rWC3
X-Gm-Gg: AZFdTZdz0mxUPZLcHAHk9wtXkhIJN7bWJghz8XkyFcNV6wnfGE8AqAUzPTY6jE05TeI
	PofeiF8u0vy9baMXV3aO3pwssg2a/8gggtL5YjmZfQQIQX2zG47GAfveJ3m/W/YeqA3TMAeYSsj
	0rLNYtoNdUZnWqLXLDADrdkkrVia0PD4EUPw2t7s10zoXsj5VOLJAmZs1vQIqvt+gGqK1TD2IfP
	f2/2su0hNQK/kc4yFzK7gg9tM+RjDyO3GCgVEI+ZS6VeqiZIvTYkQSGeJa59HoHAkkTYi5UkqT2
	/0GYaX/AOZz3nPGWF4zjhIhfEA1dkGsJM5hBfRYp934S10ljXwohPXFqQg7/dJ0uPynByZcfV4i
	p4Kuf8auDqiG/HuRM9XUE21JCNMCF+PpewRuDAOTV4b2Mg+kppA1vztweHH7+UAhTZvKBW3/BIC
	wu54lp6DdapKX/Ca6LQEalMORSZ60A8WqUil5nu4z8f2NKyuMmfE9qfz69GOy2J68H3Q0jSfvD9
	8/u6x11cldRYXul4GfSK1lsUUScNRJ1t5i91Wq4mRxKtuQZKYpKGbm4ZuHYr0aSEHhkN1wRrviJ
	pI2TDsie9rIgmGOW+HrwT3cceY2abOA1sr7g3u7FGCZ7O0ZdvItlzeZJYn8Mp0tdYsluNGrgivo
	=
X-Received: by 2002:a05:600c:8708:b0:4bd:ac38:3db8 with SMTP id 5b1f17b1804b1-4bdcf8d62e6mr54170025e9.24.1797959315783;
        Tue, 22 Dec 2026 09:08:35 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm21385087f8f.19.2026.12.22.09.08.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:08:35 -0800 (PST)
Date: Tue, 22 Dec 2026 18:08:30 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 25/27] selftests/landlock: Assert WIFEXITED() before
 checking the exit status
Message-ID: <20261222.00f1859034a1@gnoack.org>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-25-c52f23f7ce33@gmail.com>
 <20261204.do2Xi4yee5ah@digikod.net>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204.do2Xi4yee5ah@digikod.net>

On Fri, Dec 04, 2026 at 06:08:04PM +0100, Mickaël Salaün wrote:
> Could you also check that waitpid() returned the child PID before
> looking at status? In cred_transfer and several FS and network tests,
> the wait check is still an EXPECT. If the wait fails, WIFEXITED() can
> read an uninitialized or stale status. Retry the wait on EINTR where
> needed.

Done, added ASSERT check.

I left the EINTR retry out for now, that seems like it would convolute
the code?  EINTR can technically happen on a lot of other syscalls as
well here, and we don't usually have signals sent to the parent that
would cause it I think?  (I've never seen failures due to it in the
tests?)

–Günther
