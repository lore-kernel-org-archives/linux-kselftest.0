Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131005;
	b=MxcWGGXFdAA43C89xFTiB9bc+X2ac6lzJFinjDIgFsuzLTwlqf/h97yFmhTNugrvYR5P
	 SOkBfdZsbv6g5bNYfWNPD+STtSLSOk+VCZPEIUizQ5y/j/qZui56pVITp1Z+pCA6h4iCh
	 QefmuVP0010L6UjyDrMDzoYdR0/3kyeRnA6sAOowkA60m4gzmpK5tJN9fJ5s7Utu5CG2h
	 k3qvUultL4aeVrCl4CrmPlBJBrSyOeGEX6Sqso5qcmu1qnCQYSPsjqiRsdPV5m+6TfVHQ
	 UTs48GMCgeiyEN9JUpmJ74Dnlg6DXZBhJhIsPo0VWExLRi9VDjQI8J3IVQX46LX2reA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=LmhoNFehrsoOn9rr461BINkz0qKY0IJ44OTj9Q8LuHQ=;
	b=AjoPq+8k+oxIjdy5rM+cyQqu5Bac3qRqtZdGLem4+e/Qm0oXnBdeZSGhBENkHfTixx5c
	 Na1lzvWpSrlrjguhTw2Vsrs32a2Xm0HIAl7/4HYg2+4qz7sFBGqeFuvAfZXu7dUSIQ44a
	 zwY9/Ml60eVR9/q7yd3XPnLcYlMPt7bIUfRe+DduzS4nBI4TaLAmiiSaMzMCFnuwt3pQU
	 kd+E0AWVpTBGe01jMima0mUVavPsEGeDqm91UYjHUplq4zQgPcFRA0+U21XnqQFsnmPzm
	 KOjd24UvGayMi20hRbVFBrcdlWP/PYxBWZWh+j+YIXcXBpBO1AQXyRbrpuZkE1YvVCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="gBx/laSN";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE54606A320
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 16:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE54606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gBx/laSN
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so20608685e9.3
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 08:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798131003; x=1798735803; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LmhoNFehrsoOn9rr461BINkz0qKY0IJ44OTj9Q8LuHQ=;
        b=gBx/laSNGImS/l0JMLm2V1qWxuFHnS+42qChXXjNw0FmLNM3ULH3BnxAAZUZCg8LNW
         NGYzUm2d6mRvpluuNkp6y43TVaHQY8xyLmOAdEsGytWlHxKgN9wcD4RhtyJpbNX4rCw7
         ZqJ9gJSIK7d+GBQXN8RdgizCiVXtEUWE9fzfY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131003; x=1798735803;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LmhoNFehrsoOn9rr461BINkz0qKY0IJ44OTj9Q8LuHQ=;
        b=nJOBmJOYjdGNfoBC+51gih4YTQOqt6Zn6vW2rnUqAAki0TL0mPwaShKBJN2Jl9Z3jw
         +WBHtf7v6FYS0mz8vtG2el04wqQxS4eNNH3fHnidgV1EM3q29UT2hU5EUp7t3BJnd0JM
         xChwbXgIIF42IkxDhOosgGXhmYL/7fCXHbpYLqMFiEdUikfDPkeCvFK9K83pDj6WKcqb
         4YWmbH4aRb2wVRdeT6qBzP6J/Pp0qNvkhIzFmYjkh5REp/kVhdD6CLQGL0KScjETuUDO
         0ebzw6DAai92021aLHzzOuP8tcSlw1s4v3Sm/17G50DD/spuHFFMFfYV6+I9b2H5fAJB
         8ZjQ==
X-Forwarded-Encrypted: i=1; AL+hErF1qFwtPmKr3eRoJOty6fLWdSHn+T1yrovhEq9tq1xBPTxfdhipK/ne8VI94hiByvKswqu0m9YyJffSen5y3VI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5qdEZ6J3Xi/kADGaxNtgLABWJ5Ni7HkSIqK4VDI4Dxx9YVr7c
	yx7z12gtTWkBNMDlmD6uoArUGo9GgqF1EWaYlxSG/HvD2oZsWZkGajEi+HRiANamZoQ=
X-Gm-Gg: AZFdTZcYO3xh689bmlupjfJp9ew3nXo0j8Mq1mJ4PXC+8uNwj30HtEMq/sefT+DVcRt
	5lohGGy1xG6Q5VOfBQEmfODeGs04ep403jSBejxRRoeIgs0EbAZQuDX+j621FvKvEKAnZSGS2lh
	k/hfOh6nq3AHQfZJrodylrq6GXykfDHlxtnn+SRqw6oVT+Yb7IdlwGCNVls26K3nDIu1kThhT/V
	DVkA6beyJLlGOxuFMJBs7/3nUHfQRVvWCu5AxF5H3SVwAlw6waFHvUBS3Bm4n2+TtC/6rAYOrVR
	UenPEkE1cKnCH6HZ1W3xeM1JOyQ6YXfpfsCQxdz6nym0Z7J7dI9BJa7GoKnovVGR7QZhgBHK/M7
	5m8cVLSywcOhlpgEGMLjvRHxWeREU2GtnRK+gQeuH8HEpl52qXOxU6I2Cqvr++nyIxq6QWK67vQ
	BSGHS6It23KbnnfI+FLnGFkvlZ2ofDK/4wpuFMisXKgi1p7e5Obqe0H1XlD4uY+hw+0mBuxxjqA
	LqIPMmraqZcsVq0dDxT0C2WMeWCwTk4Lcni+sbqf7s1fNIbQ2cJ+7yjLYdFZT5XBEk/g05MkDj7
	4S6zbSmFlRxIgXHvQqpTDG/1gr1BxwYXCW4yyAhHWpoYbwvkB4wmwLAK6Rv9XTdTkZv90i2rWSr
	3iG0TlAjBuQwblyWZmDvuV6ML0IiM0GoIxmk+BT0myNEqP7T7zR5n5ymYXGQyZbn3fKZOIc3LLn
	9lOrZ2itIy1P4WjOXZblYFF1plZY6/6EeuRKb6Z1jNSywDLUJPbndKgPtJDXTunQPs1VLmXwlfo
	dD/+TueMBAj
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr167994205e9.34.1798131002176;
        Thu, 24 Dec 2026 08:50:02 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a06::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm289294025e9.10.2026.12.24.08.50.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:50:01 -0800 (PST)
Date: Thu, 24 Dec 2026 16:49:58 +0000
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <ay1NNuagU6l4kpw3@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
 <ay0M5s-LZdaBjXSP@kernel.org>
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
In-Reply-To: <ay0M5s-LZdaBjXSP@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Mike,

Mike Rapoport writes:
>Nit: in this patch the struct name reads a bit off :)
>And even after the next patch actually adds stats, it's still somewhat
>misleading because it mixes state and stats.

Fair point :-) I'll rename it to struct luo_incoming in v4, so the users
become luo_incoming.state, luo_incoming.files.failed and so on.

Happy holidays!

Chris
