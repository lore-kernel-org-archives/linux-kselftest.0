Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413816;
	b=5nT94B9wSXCPp02XHSzjqX9AIzx2L58fSSuu2/T8fawnDrq55n6/HTITtNZR2l3gfYza
	 xdujLdsDnqiCCI9rkWtF5YexmUmnV+AXOsYCOgb3BwSJnAlsR5IOVb9OrtbUKQyrJc/Kv
	 ZP+Gm9HmgUOEy2rhyDU4AusiX4amYKyax1Ii6R1hDzsZOWNecNMR++cbfXFMvjk/VtPHC
	 ZeAAHbnmSfEWJA8XBivUxTfJ5yyb89EwlS2V3x8v7BOsrWP0oA3CuU/WSkeonZmv4/W0n
	 gYco6zsMoj7Idyc5knwGejTgrvtG6jSrsdRgpwMk195ldvhd2qQroXvwTHUpZ5QUygw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=kGtd1q/ZwJ+Vm1178wiMBfMZBhk0iBlT2XuDeKhqQWA=;
	b=XEFKdm5SRQTPUnw710Cd8lD5UMb60+m9XR7rej9HB8LoqQTJxd6YR+hkQMJwftEH8lKc
	 VARWfhjwNyfUOUOWn6di49JQJQ7Bnh6TJOeLpo9C/0mfJxBRc6DhYD79jGwx0pLv+cWap
	 IHH23gNdI2sLUkUDFLXvOOXNQ3Y0Wccce5P48mc040mg50oiWyX4lFmnCCSLU6P/lf+Q+
	 89phuXesTIMl4VBkteuOG5v2v3+5bAsYZLl30WRSQ9I71G5BNXHiAgp1fQnRhr4r7rzKG
	 N8N+GfljNi65Y3ABmqoYMPwjBcXMFapdfEoLfT8AuK4LXQNusB6D73fxSk3BV+u80sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TawYTUal;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC73606A322
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 09:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC73606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TawYTUal
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1220802f8f.3
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 01:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797413814; x=1798018614; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kGtd1q/ZwJ+Vm1178wiMBfMZBhk0iBlT2XuDeKhqQWA=;
        b=TawYTUalibnP9uOkoMSZlM8Od9LZ/LbFUcxJBOk6e8uKttxJXwfglp5KHe6UvDTfrK
         Uzei01X4cb+XAy1ZZtzhHlE1GR5+wFbebca86yq/M4Dv1bPTmRce1tIrxE5nDbDLptG+
         tVVeQbOZ8hyJ5eg/AcrPmQUVQBIqn5tFC9xPk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413814; x=1798018614;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kGtd1q/ZwJ+Vm1178wiMBfMZBhk0iBlT2XuDeKhqQWA=;
        b=J/6+r1DUui0BUf2Mn04XjCu0ZtlBlRIYcBQ8zbCquQjQ//T3x6EkCD635YhIR6RZ3S
         VZW2b6hWvxyIZR9yCwkC9cJN5aHG/bHzpA95xaNrW07P+E/+Yu/lFC6At25IfsFX1BrG
         bFTmTHpLcR2alI6eckEbBXU4rRwV6e2q2BaaWY+eUP7ZSngDn6o2XS92JkNv+c4w6eZd
         WBV1ZIV66Xyl64TvTewesQxdpH9W+iJL8hz5fQ5rUFh4xDvM2zSUrUgZBwhp/aaRADzm
         jd35mSL6Zrg7H1/P5qBfWhk3qKws9ZhEs4md6orKIsfNssiAsU+jkWYurkrG+4meeW2Q
         vOpw==
X-Forwarded-Encrypted: i=1; AL+hErFmTOxGZtvekng7YWTTP+hV6vBkXfC7IQvPk2WX4NE8t/+qm2ko74z/oTMUU/ghq6/+xuv0H/i1mkXRfw7YV14=@vger.kernel.org
X-Gm-Message-State: AB4q+uEopITK2C65FHD1jQ08LbpLPDtaXr59cAAUZHiQ6f68NpOPGrFC
	lSwEaGj1Q63WMdEd+8wMitk1XX02RxNMXrDSuw8rlCE/9a6/7P1nt4TohnrLocBUy1M=
X-Gm-Gg: AZFdTZdQTfbVmLFmJrDrGqYgLchBxl74YBJ+u301RNyS4TpFRvviztKx8zAIljGnyvv
	xjIinaeX4KMjwLm8zDyYT7B1MsSv5EN1ycZFHGPwZplXJIMLX3PxLO9QcEc2W8JYUNW5GjnSx0O
	YlPZjf3vt3UNUEQKm+OZ1voEADhU7Var5ALio49Rfx11/HYFX/NtyDsvLIX+xjzb0y45bTG6DdL
	Co2Dgjl9KdTH7WEP/XhqfdrblxM89P5cvagIFAEv66uqpUvrls2qrOTfoai6E2phUykpP4hIUYT
	2t6nh/Vt1zBil+yjkx0GB7/2hfkSsedQX9atlzUQZgGcJJCqj0KZgl9gY6xdtJOehqT1/SXA4e3
	L+cp6jYaQ2wwAaqIky0LwBcmrAvuwBVv/095LPcLWFACU9i/oydthcjQC+cSgWaeZ402DR6gn30
	iUsQmOHYsGe4q02l/jzcsavX3v5r/HNHES1E1Rh5dl8WGzX/b4oSi5abt3NSeamE4iO/mGWbXi4
	ESGLVnHhf7rp4eazIA2XY1ThbuqCz90isfXCB9UdoVckmKxpSwb8GOoLbkcPIZUGbOivK50Oxx+
	wHoj+5R8dMRWMum0Q3rTqc/5m3A/eqvFv1FTlW6paoBuekLqcT+w1eYek031+GOL0RXMz9Tf+gL
	89T2KLilkeZXEUzoMa6vuoPFa4cPE8V28lvTyFZVbep1clSt/lAZfY1OK1ZB86uloRbGZ3fR/GX
	YvFkZ5hblMbEHl0PteB7dtsabWGzrQ++JLNSsnMwZiFussU/TwCqjYKqNQgQqAeMQey/uHn6GRR
	Fn5Z7o5DYppa9pw7ENfqk1dk8obdsBVh/apBSCGbbis
X-Received: by 2002:a05:6000:2403:b0:4ce:f18a:4888 with SMTP id ffacd0b85a97d-4ea7f760effmr2798388f8f.40.1797413814214;
        Wed, 16 Dec 2026 01:36:54 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e600sm4289568f8f.13.2026.12.16.01.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:36:53 -0800 (PST)
Date: Wed, 16 Dec 2026 09:36:52 +0000
From: Chris Down <chris@chrisdown.name>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Gustavo Luiz Duarte <gustavold@gmail.com>, Simon Horman <horms@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org,
 netdev@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de,
 printk@lists.linux.dev, kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 1/4] netconsole: give the console of each
 target a unique name
In-Reply-To: <ayJXFtReS0gBtPGd@ashevche-desk.local>
References: <cover.1797363782.git.chris@chrisdown.name>
 <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
 <ayHftEEAiiK_Qp8q@ashevche-desk.local> <ayJKpBwWfTEwUjnf@chrisdown.name>
 <ayJXFtReS0gBtPGd@ashevche-desk.local>
Message-ID: <ayJbtNe3XTUDfMOz@chrisdown.name>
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
>So, everything that depends on it from user space will be broken.

Hmm? The renaming in general comes from 0d97bae9abbe ("netconsole: register
one console per target") and not from this series. Or are you referring to
something else?

The commit message for that series already says that console=netcon0 no
longer refers to netconsole and shows the new /proc/consoles output.

Or did I miss your point?

Thanks!

Chris
