Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595464;
	b=yjI6V15bGG2FxvTu3Q7pC5pFJNZRHcSZAd0+IymrdVfB/+iO0+XrSy757OHgL/xuwjOF
	 1T+Cv2SPEvg46ieVywBYsdoOANtEsy50WDCoRLVAdAwRXLKQKTKzuhrVxp+BILs/3Btiq
	 aTpEtx3AdYvhHWdcJkrwb0amvx0RFooVB46eo4CVDWP473qT3XYfx3KTFwHeUrYR7pT3+
	 ZMjYrDA8EWekkvaUE0OZmpWa+Azkt74K0hFBTq/FvHQcqXDdiUFcSo5jStKwHF/RaMtlD
	 HSMS4akND8qLmxpg3Q9nDbz+H8JNMpk81ReHDSVK3TcurEbJ7+PJT4ipi2msNk+Vl/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=GIDlVoBr8P9Awd7q8hP5g4LxL8/kclPAHBNBic2Stho=;
	b=b/b0Es7urbVwRj3AjGXHAP0DFRtaSAENAHryfdiB3O2nPB/9xnol4YrSSVlrumgjRC/V
	 d5Q0s2/8MwwohzpXgorS9t/AJNPARis+0KhF4GM0Io2C2Ppp8L+1fT0c4pkeb0CwtFcVp
	 XnmS1HRAYipsQ7HirdzrAfNkdpfCPjP7J9IRtDOS3M3FO6Q/o+0unAWurbQ85l8vVqilR
	 HInejPYjqzeI3EruPdcJh9mssL8PgwRMb2MlekOmYgWFyrgbSCl03HC3VC6TOMawoIb1C
	 afG/hcpml3om7/4AJE+y4nxklctHuWNjvHNh8nuAGcNo4hcAJ2eBc4X8ZBWZnbxHoSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wYm3yAGZ;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B258606A68D
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 22:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B258606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wYm3yAGZ
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4e18369c8so16109417b3.2
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 14:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796595463; x=1797200263; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GIDlVoBr8P9Awd7q8hP5g4LxL8/kclPAHBNBic2Stho=;
        b=wYm3yAGZIdArKZbL7VM/CHRkGDgD85pYML8+/dzW1RdgJkCK0SOT90PIwfgE20w6/S
         Xuh2pOIU+Pejq/S3p+uRTGAS0sfYIYl5kztY/QB442tChDE4OVhyD+oo5IlIKCQsDNQr
         ELi6hPDfGyrsUX/WHCh6GwpxcYWoBLEglpXr0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595463; x=1797200263;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GIDlVoBr8P9Awd7q8hP5g4LxL8/kclPAHBNBic2Stho=;
        b=PO9Dba6IRNyc6Ujc4cWf1Qn49x/hS/Ukdx9BgNnbBurbWyO0ZqJsVJ02Gez5vElvz4
         K7aAvVRgcWl3gb2qbbgmQhyOa59g0mufAhpbnKZHTlHJNdLUWjbEIHtg6FxdMTZyZMxY
         5NedjJVR0lGirgovFvxChFjnI93I0ldV63d+KgdrQgKnuwEUHqyxC/a2r/EOOemCv8Vn
         yfhbKV5xYlkITZKbu3L6MxB10mCthmUgKKvQZBr1f/xJxZ6dGlLwzheSbWTe70DP39op
         cP3pLdQunP/Of3BjXKUXY39O5ZLSkeH9M87rbt27Vm7kxYyUHqh14ZQLXWhi8JBcVuZo
         0pQQ==
X-Forwarded-Encrypted: i=1; AL+hErHedBK0WR+cfDUfjVqaWTnL0P8JZ59Vt1KKxHE7glAtJAXG1JOKmo3F6ycXVJclJBC/SKQXKRmTGlmmF2Ukrkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/tBt5vY/Ho/V6OK2+EGWL01d/H+9DeBpiaNjrCampM2suRQ4V
	osJiT3Ak3thn3435Jiq2SFiyQJ2voBusVAbbiFBtl2ar5FK9gCSqyC1mO5lGRQPp7mo=
X-Gm-Gg: AZFdTZd+wSDebk5BfhRYUyW9jsjpUtPNC7Zp1VK72eUMeSPxI4prIEukE4p5VeJkuLD
	N88N1Y6LIayB4RRCeKFNlBDBVpas3AP8WSDAtxIgABg20wizTazFk82AJ0i2hu96rrbjJq7u76g
	iO3rzdS4M+Xvzls9LlhF87814K5QDEKIc+fXzyF5fHAlaykMJJYK/goTB6r7YpUQzYFNoRqsiEk
	hR/x7GlAzLPGGFtw+/7vkHq2BK4hFFsm+i5XIvgIaBOwBzI+ml3v2ijEplHOILJEkornWclGasF
	r4+yaeDPWcQOUlM/2uw7GhhI7/lmepmnKFUc8rDU+XiDsZtdZBTVhB1zGXN/JjW1YeX3+ldr/t4
	JyAn6YfeR+saxDOWxw2KChVYcvBGYIogOQuilEq+GmWl+dLiO2ybHtp6VEZmDLD4AXhxhxoW3+0
	0rGPdu6y0yN8zIvIKu24C+QhFDw7MZWz/lJHAr6ilXGrxovxYhKuGc8kYQ/gf8nEhurdwdbFEov
	o4w+ElQb6gZIL9wscpRZ4G01SQNkFd0Gk0dlFDj8ucQLawEydQugnIpHiJ9L60Se7OhjVKbAQBx
	jZ6PugEqekzUHyr9p9cmzuY2S2bi1/EVUzGhkC8zpPq+SDSHTmvanM014eWnGbQoh4XWOre1g3t
	C2WgWpyRUuFU/5nEhHdy0LcOq+k8R8aqkUGwqp00uoxUrLwyF/FPALkoxFJjlEIdv6grbY4EnU0
	l907aQvJOb5tL38vzLs1bhMdtqZfzEOQR3xj5FGWiZqUdap4ehBCzVUIAUoRXLR3ZzWaJ0UBhTt
	0mQLhjxjBoz5LPO+rYMan4=
X-Received: by 2002:a05:690c:c253:b0:8b3:2af9:11f9 with SMTP id 00721157ae682-8b660661e24mr31672437b3.26.1796595463219;
        Sun, 06 Dec 2026 14:17:43 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050e5sm37532787b3.1.2026.12.06.14.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:17:41 -0800 (PST)
Date: Sun, 06 Dec 2026 14:17:40 -0800
From: Chris Down <chris@chrisdown.name>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
	Gustavo Luiz Duarte <gustavold@gmail.com>, linux-kselftest@vger.kernel.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, pmladek@suse.com,
	john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com
Subject: Re: [PATCH 1/2] netconsole: give the console of each target a unique
	name
In-Reply-To: <axMmKtBfzEW00KSR@ashevche-desk.local>
References: <cover.1796410817.git.chris@chrisdown.name>
	<17873a1a6af2e6523697df22d83bb0a25b5298bc.1796410817.git.chris@chrisdown.name>
	<axMmKtBfzEW00KSR@ashevche-desk.local>
Message-ID: <axXfBJnlDDxHsGit@chrisdown.name>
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

Hi Andy,

Andy Shevchenko writes:
>Convert them to Link tags in a form of Link: $URL [0] and so on...
>With that, drop the blank line.

Sure, will do in v2.

>You should decide consistently which style (network or usual) of multi-line
>comment should this driver use.

Most of the multi-line comments in netconsole.c use the networking style,
including the one just above in make_netconsole_target(), so I went with
that for the new ones. The ones with /* on its own line are mostly older
headers above functions and sections, like the group operations one, and
I'd rather not convert them as part of a fix.

>Would __must_hold() also help compiler to catch some problematic cases at
>compile-time?

Only with context analysis, which netconsole isn't built with, right? Let
me know if I'm mistaken though.

Otherwise __must_hold() looks like it will expand to nothing, and turning
it on for netconsole would also need dynamic_netconsole_mutex_lock() and
friends to be annotated. So I think that's better done for the whole driver
separately than for this one helper. For now I'll keep the lockdep asserts
unless you object.

Thanks!

Chris
