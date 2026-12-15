Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363874;
	b=Hk8N3rwBS0fld8tKsLxEyxZEJ5+WxzGVa0CefkGg54HfZbOYxGM8j7NzZidOke4UhmXM
	 L0bAnBVX69IAQ9gvlosKzr+nXUzQGie5V7IJlSQerDq2Vy63MjTI/thahZe4edD2qVvkb
	 5MGPfafEj37M/4Q3u00ts6bLXrH18QvUNAt+UW9tF/lkWIpcoQ5Zc8x5C/694NSQqA7tG
	 Ai00ZMgPf+7tWmW3FjnY/Gu9A/t9/lI0cEd4D5o9tcftzayZaqQifBY+B1W9s6cJTS/3J
	 IyUYc4En1tUVbAhKgyIAB//0LH02gkxs+ac1M2/jMnjnFT1KpGm6wHBCteu0d9Qz1FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=w3hDUfvUuZcYVYq6SsE3OuyqMg5PYM1yfBnke2oQj0k=;
	b=o63Woz7KPNXinyOHFY1owGJX/E/tZzRt4Hk1h1+d480zBXzcvpcLvyPKi+TOfit34LRA
	 4w1QTy1PvAp+tUU+Ip5qf0qS/smm146qGES0b+N3ELTG9AIbYUg0Q0VSNRqv5v4V7/eQg
	 F6jkl+fttosByLXWyZB5uylfTNUsFlztQmJOPUTEwyAcNuiXrQO5K6FKILinAGljDSR5Q
	 IwRGsnlkl//d+9dyav3IpzaQfCPmmokDgKq3nKnUXXxIO3vQ4Bf2OaKuOw/8hitZgCmDi
	 vDrMBZTsU/4F8a9ua6aNQHXq4FMFzIHiCxY+t1zam3bnwfRnoxSlaUMwdhkX7GIDQGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Aj+Z0mdb;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86800606A68B
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 19:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86800606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Aj+Z0mdb
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so973385f8f.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 11:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363873; x=1797968673; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w3hDUfvUuZcYVYq6SsE3OuyqMg5PYM1yfBnke2oQj0k=;
        b=Aj+Z0mdbIAUkGnGI/o78Co82ifOceilBQycbiJhItQ9vdiz9+DYAsYac5GRovUggar
         DxNzyNTXBxokn646gKBvvC3D5vcJ8/4Nhhp+jH7UoUO6O2GO1GhRwr8i/+vm3//zqAqE
         DeTczBA4rptDbGq2ZZ1bIweiJ5Ic0i5q0gh1c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363873; x=1797968673;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w3hDUfvUuZcYVYq6SsE3OuyqMg5PYM1yfBnke2oQj0k=;
        b=XBwIFrmxz1W6x5cyRmsG0CqvZmXjeOz/U4lRMg/79b4E+W+4DVVVNPALzXb8/nbKwe
         Ps9vuxOp5oK+eCcuSGvslaPDxNiNltZL1udHYH2yp6FLAzrQsF3n18VhQB2rM533SAWR
         BeEo89jYU12QEomRGfM4w6amnHEIr1334piMco1yefkjM2d7MWR+K25xUMueW2BsXo3A
         /0/PqkpOxWh4SGWVYloDURw31CmuY9JdKViY1GFN4qYV64aFjCCj6qguO7y/eUSU0Sa9
         2USRx8kPzRrO7jwbLLO1wAI94bLGTGXJr06gYYcKyNIHk2gDewFOvgjOHb+uUtg21Tdf
         bPUQ==
X-Forwarded-Encrypted: i=1; AL+hErE8ad/U3TULnpwcjjDmI+PCRs/mLpykEurpnsV+zw/nGmNWVe0cDVu43LgFn2ThOQe1+C8wXt2YhiSuNlAg9tM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlH/S5B0UmO/X4LbLSgUqUZS9i2poE191H8xkurDoOwgKvlrGt
	XPXQ+lA3rjwoEMA8Z2ybYSYMy5yaiDextftT7lFhqwg8GewfXA/vKzWeE53tPSqpwY0=
X-Gm-Gg: AZFdTZeh4I0iEOa1YQGlJq2GH/CjjbvsPFWWZ+a8aCrrpwzgJaD71U+Of91kjn1eOzT
	PdrTnlTc+CWiptjYklkTy8a5na86pWtALAj1BvlJquY7BP5VV9Ou847/JOH+fBsV+/cUQZYzdkG
	7pwbAp/aPmE/ZJql7/JluNs/UAgZTQDGvqxXmr/BK5mPSHoBdda4Qc2dGYLAwf+HWKCc9hdrm0H
	hX0DfBfGJicLqrxTeCy/1uWzpHTO6M5idnZK0UX87orLkafgkf1hyNq2DBP2O3ntPVe1sNz3j53
	ZkW60x7KEM4Jlv1ii0E2AyCBFi0ZHi8/ncheZ0iAJvNcWO7T5eNXcG8UOZ2FVL2WwMc9ydWn+zN
	PQ1M2Ymdj1p56cQOMxRl6j39qi9emE15uAoPC7vEpJymhaF/GXQHZdzT5QIIdTpddeabEm3d8aI
	cWueTxVOWonVAzzRKxTvR5gcsqvt/ri672yC7fffLcB7QuVRFCKobr5wgBQqXBkAEzrMvVKgOS6
	GGmwTJEHKZX5feOxC9q0Cwru0ejKKrI/H2zrlmLMKQegfIxLQ4YALGN11b19Lcljzcs4/BsmTPZ
	ZY6xgQNC1hfHTCmuWGundNa7YPV6szg+ITWZbTjOj/I/zS6wsCsO8ptaDi6MAesPc9u6NxxWo8a
	sJ165hLqcDNANXJnRb6u4FiJcSPZNwKGPIGH734yOBxMj/g6rhTBw4M7oGbXaztf06FSCnmwLsf
	LAm49Sk00ir1UbwlwiZBRzFqeWYTCog3fGP/JwqllEaDI2E81Rq7on6pLKH6eiqt3RrTb5rLpjy
	oK9RLUvQ9I3D8Ch1CnvhOrXxfzZDjPlFv6bMY5WEtNI
X-Received: by 2002:a05:6000:2b89:b0:4a4:d03b:ef34 with SMTP id ffacd0b85a97d-4ea5b993aa8mr316696f8f.17.1797363872810;
        Tue, 15 Dec 2026 11:44:32 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f261fsm483289f8f.46.2026.12.15.11.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:32 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:30 +0000
From: Chris Down <chris@chrisdown.name>
To: Gustavo Luiz Duarte <gustavold@gmail.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 linux-kselftest@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de,
 printk@lists.linux.dev, kernel-team@meta.com,
 Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] netconsole: give the console of each target a
 unique name
In-Reply-To: <CAGSyskUR+=gPYDjQUj8bUM68_D6Wzd4p9x7yoVCo1R323LEJpw@mail.gmail.com>
References: <cover.1796594604.git.chris@chrisdown.name>
 <CAGSyskUR+=gPYDjQUj8bUM68_D6Wzd4p9x7yoVCo1R323LEJpw@mail.gmail.com>
Message-ID: <ayGYnjYLZGGnCPAK@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Gustavo,

Gustavo Luiz Duarte writes:
>What if console names were a fixed prefix plus an ID instead? A single
>IDA shared by all netconsole targets, configfs and cmdline alike, would
>give us netcons_0, netcons_1, and so on. They would be unique by
>construction, with no need to walk the target lists or take extra locks
>when a target is created.

[...]

>The target name would then stay a configfs concept and not leak into
>the console and printk side. If users need to map a target to its
>console, we could expose the ID, or the full console name, as a
>read-only attribute in the target directory.

This sounds great, thanks, I'll do that now in v3.

Thanks!

Chris
