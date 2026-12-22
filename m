Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966138;
	b=ZQ0WPoai8VjoaXE4WhCFbuI7vuQyI2hCiIk/4VzoOuALNXvFWkrB6Rr/ZTTxi9J9wBQt
	 53TW96dsnXYDJbqMBQjkGXOHfD2VkfV1FRiQkc3pMaH/U7xSrQgVtKrTV2opbXXzMkmLq
	 MucpsNPrUWZz/jz14zjItXE6EPOJWdsV9xpuKAwK0yb0zJeXcLuXV/QbvG62gzVZrlsit
	 biFW81QAQ9rS/Caxlrpa3jQ0G0K/YcsGQVCqrjvm1ocdAMKg8nW8IfL627x2RHHmqcBkV
	 r4x4koWtb4wAksMHtJplM5MFvmvgMe2QzWbieUd8e9lrXno2RYxv/BwreBmXGweFSUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=edofoGdBf7z6db1YQUaFwFQEPM8TfbubHzQJUMn6wS0=;
	b=TAv/OLHfjuMdPBG8KccYK+12Dqy3hCqhwV6dKAEdWGgZXF2VLlwalWKe5dPScJJ1YGTc
	 eVrC0SEt4qV8fgoTsfjuvopCcYjSBUFzCv4EmbYWoSGCM7kfRbs9UwdBcyrFC7P/Bs1MP
	 8J2f108ecEfGHe2e1TqhmCvkuZXind86HPiWBdfqY4+8ozCVsTR/7RpiJn7n/Ozpyyin4
	 YeexV5SitmarCpCfrNlvec1uA79hfLdtkVeUx1PvqTSGWKOqVxxgUNjFEtvt7i/+i3JIZ
	 9oQQ3DZGtnfZIBaKGEhah2BCl4oWiOgBdFhZzMz7uCaBK/VJUN9TG2e0zXqLOObXqRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oU8Lh5VN;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A068B606A681
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A068B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oU8Lh5VN
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so8669015e9.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 11:02:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966136; x=1798570936; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=edofoGdBf7z6db1YQUaFwFQEPM8TfbubHzQJUMn6wS0=;
        b=oU8Lh5VNFb+M8DxEGZJjIzI2UxtOrX+8w6MGZ/KO5TfMaNqPBQAs6W+8oJMjxBSbSc
         Z1FyASd0PP7iH43dGy/1XEX64UX7zAPRuoZx2ECx6zyQI+N6tjYtck3KxkWLv2k6W7Dj
         do55uig298sxoelRZ374AqQ74dwSKeFao1Tic=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966136; x=1798570936;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edofoGdBf7z6db1YQUaFwFQEPM8TfbubHzQJUMn6wS0=;
        b=lOGdQMp6m0xWU5fMHGohhNDfQ/q1t201IEBkpRogN1tOZhan9QepvLxTpiWadRuPuf
         nW/ZTfcydGBFpkFYZQPpa+Lw6uB7N+YWwYE6jlGLybFF5aspmFEObRM5CPGrXglGJXcu
         EJ9w04ADlyZdx2E/XcylonHxfJX2C+H64jPIYxU6Jqt2iKFFEFYSkRFN8IMfFeJ+fbPh
         n58Gm4Agrwu4vS0VEYYzMnkgHGPcUe8XGhZIaUGUteRB3jUe4gYrY4KANJ9BbfKxJZLf
         JKDX9DMC94XPPMtiTd+215+KJeRykJnqSr6cA6JJYBPOxo0oO9IuYPR+4+BWVzHqRdo2
         jUyA==
X-Forwarded-Encrypted: i=1; AL+hErHZdu80gyZMr5X0iy3yaLI7wC84Xwj7mwH2CKhSGYVYrROTWSX0b8lral7zvuCueeZTVyTXN0Y43cv4UCBATbs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMIK9MncYXQ6+FUEGIqjpBd6KSAHkATC9y50B1IixbSxoJssu/
	0joG/L5e9gKRM12A5TY2QwJzDkwGCwjA1G+vIuSiwTelBhRIq6XtudsgRCgSkWG2eDA=
X-Gm-Gg: AZFdTZfY9Lh+LvQ0l0ozUELxh2d+IO2lNYRUVORMufQO6+8VC9jFzvIbgjKY+M01wCe
	WIAVsg2/KI0aijhEWJrBTFzm/aruGxWYe36cgcZxDgXT+EZx/s6vQ1GcOdRsFcXdnY8dkvnm9bC
	p+esaZkezbtotQbM8J/L5hllMYJukgvF2HKbfNWxrveizQatABtWSLi6E4pGQsXM3KlP3Jqs9GQ
	trgjcXt1mCNikWDWv1Wi8CXswwp+gV5vk0LQyVF1hlkTAx7349Tec4pFu4lTYM+UbFgHeR+bL2/
	w8Wze2d0KgDUvxyPx0u5LDwIwAHwvuA+PSsu5CKGpT8VsrmArQAYfQ7yLg44azu8Nev6Vj3a3pW
	MP1n5xOzFYmCnAQNDoJE+zfN6XmcICRFKCpvRhZr1bq0ngVvQnCw59PVM+uEQ5jpM+Vyur3zXjd
	SjqqBXrzml0etfNrBwSuu/+2SBvlyDzi5Bsd/508nmFGtXuPrzv2oLqgxBMlu+IkwWIHGLKXbWD
	4mDlEYfGz6lj34zhlkZ6LO6S/Qsr+2EDOSEESZffeVPBS+Ehpw+AoFwpzuTa6t6Lo+NqApED1AQ
	YOGLnbYrvbo62MWY7NhoIm1boCQ0Kg0XiweNwIBa5hnDuG/Mv4BHKckABELD16uhZVBrZN8SkbE
	oeUuVsshCoZ3LDPOCIbhFFftfRBilUCh5gltMyDb0xsslLobCe+Xaohit9Ispo9o62caJIFxYso
	b681j9eVPUbYxLPG/WjaRUYMhHRpWh/IRVKXxC7MVREqJ9qYMWM0QCUGjCMI6s6xxRdSdILtAwd
	TBNFWxQf1J8
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr62272235e9.24.1797966136016;
        Tue, 22 Dec 2026 11:02:16 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm20843028f8f.58.2026.12.22.11.02.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:15 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:13 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/8] liveupdate: add sysfs counters for incoming
 sessions and files
Message-ID: <ayrJNRpVkxj-yqwS@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <cb8c6c559f619b4d30f9588a0a2e09a4738dc7dc.1797802756.git.chris@chrisdown.name>
 <179788894483.2551658.7543600994601118990.b4-review@b4>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179788894483.2551658.7543600994601118990.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>If we populate these in luo_session_setup_incoming() (see below), this
>simplifies to the number of sessions and files handed over by the
>previous kernel (as recorded in the incoming session metadata), with no
>partial-count caveat since both are fixed before sysfs is exposed.

Good idea, that's simpler, and the counts are there before the first
open too. I'll do that in v4.

>Please add: Each file is counted once, when its retrieve outcome is
>recorded or at session finish; lookups of unknown tokens are not
>counted.

Will do, and the includes too.

Thanks!

Chris
