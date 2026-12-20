Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802911;
	b=1eszaM43DksHCOnqQUsMCFtBvRXEyWQ0ZbuunFmWkye8cgBYXZkGnCH60mS9P7yuSUhj
	 /7DZJH22DujM9b3B1q9XSHXwB21imgjoS3Wevh/JZQrC9JHDzpqXno9bGV5DdmT4qvG4u
	 nDdk65I8P6JQuN1ackuuXGBrNJL7JC3PI4g1H1eaC6FT7fSpnBAwFthEfs+1Y4104crBv
	 7VoDuOBjciGpo9V1t40Nu18cxkSX25/NZ3of67OzoGyxHWa3/ikzqEIyUXO5V4Wx0+mWZ
	 JnrrCj3wAN7i009A1BEQ0kGpmYYxFd2y+i2oVkZve0PGJgsaGPAK0Zo0f8v+eS0tWqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=W/Z6QPjBDRE6JQ7d7+2EzEi1okxbm0kgTMAVkZ8XaxU=;
	b=Br/GbXcKmmjSHVyHYio6HCbF+G3ZAzPQjx6tvsJ03cAdojdIGTcu44Z4fAEREJ+gvV2O
	 fFx5C6Vg3Uif+iNKzZZmAEKDVWD5klmu6vDhTxxUj/K/GKRJ71hF3BJdCIr7O/N4w6pPm
	 H6ryg66uPgsjOIjoZ0IpXBeRn4NumkeWuoXGvf3HmwMt+t/EMuvlaggkEqVUVE2saIhtx
	 yC/pz4ZlYRk8PvAI8YDdLpFSWfoZQa7OXCucZHXHo9KBtaGXvmucAtQYyvPbMW+DUlr1T
	 N1DXCHudKw4rMH2ZLNQQzfE5oYQoQyS9CaBU1HPyfLPI6sPoLqmHdf/Cde1G39Gm9eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=N3jV0VzC;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7932606A33E
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 21:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7932606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=N3jV0VzC
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso36042705e9.3
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 13:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802909; x=1798407709; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W/Z6QPjBDRE6JQ7d7+2EzEi1okxbm0kgTMAVkZ8XaxU=;
        b=N3jV0VzCacEsM48HsPa4xKqwT/D8/ncD4BWaDxANy6kfcdbfqt0vdq4zXQdJiBpbH+
         dkA5kGh0Zd77GNvvE0m3rN99FfATrD1hMrPPXwWHcMbbQBi2dIa6/NSS/ENDkiJE2ZiI
         FR9y2NJnHAkyO8NXQWqDOwHdnbxOjlZMteC0s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802909; x=1798407709;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/Z6QPjBDRE6JQ7d7+2EzEi1okxbm0kgTMAVkZ8XaxU=;
        b=ddkC4NRkjAxciG7zm0vhq8FZDnnqAJAjOZkBE/qm774OctfcKLZdpBLJTWLOvLRoGY
         VaXWTAVUxfVkKbtvpzSF82E7AooE0L0NZQIvmDwwpum21FYsjfd9jlc5k3btVuuWlb+Q
         LdH9oXjwxQher+XP1utgeSKbumdf3/TeFf8Bbk1KbnDObPif4AiuZmqOn9640n0xg2+j
         41bjTb8l6AhZIejF78jY3dMV2EdUh/OH1iDLSMBIuxLESY239po4RyH6eKpUiUtcqas6
         30QVwyhESu8elah7QSwWEJRtKWSFpET5G4dttjhTRlvWNKqO/mbdlAl+z4N3axVvURO7
         i6Og==
X-Forwarded-Encrypted: i=1; AL+hErEJhd2jSCrv5d4X7AFXIZDfJ/MGk29a/DISQZ7g4/snY1vo/o8SQbZS2DzXeynt9o2gShDWONo0qe7MCSEYW5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/vXPIGmuEwyEl/ttWZSZbfePiEFzSTX2qNqh7nzahIDGd96d0
	fGFixLSgVLxvmHFu+dby0IYPoxgxzm/IrsyrteYtze3Xr96ARtyPYsIpXXUCLz4XYBk=
X-Gm-Gg: AZFdTZeFEwVlH0N7jZICUFn4qYDO+2oztjqnFtH8iT0CWe7vndl3E09qwif5uaL6uoG
	ZvbQiNT1LH+jczpbzIflG+/r8PWuJEcrsSud0s5TIQGmwk5LBWPTTbfT9G+Z9coYjJOCzcM7h0J
	z70GNm5A7yGaG/itTTRe6TFJVPtZwZVrd4pPwBwc2KDP5bv9ROWXYHDVtk35Q/jDFl1Sqq2NIbm
	MmeahAhAoKgp2A/VUpjHRjkJvuOOvEXyjK9X4OQJS8CA9CeeKL+F/S1hN1cbtgD50TVTi04HHFl
	Y6YoPkmgvoEWjfNRLOIp4iDod3bIPbsuTbyldkQHA4vSxhoONZJK8PmifMXs52Mn2neiIhz5721
	emz47wwa+rxL0Lgf2JVqgmDrhQaq89ePOE0kcwnRflrSAfweK3/o8mN/1IWzJw7SYrKIHXc1M/U
	xasGqKauxOOq1HrKwvocMuM7oW7gdCPUtw4b13qu+Si72CXqhqdhVi6VriUz6N02CaNR3hSdaNp
	NUp7yy3olYVvOb7XVY0ppJu3BIvjAzqW4sJ+DfrN/W+VwxI1NV7qgkIlvIVzSASZ560Efwq6AAz
	lyXzOeMRrpDQu2HqZO7LHLHZOejcY/T+7oWBeWx4HWxBN6oqIKgQXF5jupjjgIdl93qHuoqXYYb
	nXTBprNNRkp070qRtVdGVyNR1820v/pC8qSXOvEbitoveEXubYdNLv02v4X/5rLQlkgSJRNoS7n
	BZ7ROD4vCe+eBjggFyjtMy59QPqwhpew6XHgtRDuaUtBt7zsroiEIDsm0iYvJOID1HMBh2VuNV0
	6RKdFv4nMPk7k+A9Ug+i//sV3hqItiT42KQfdNbwmE=
X-Received: by 2002:a05:600c:4f87:b0:4bd:b6b5:6a33 with SMTP id 5b1f17b1804b1-4bdb6b56af6mr67571855e9.7.1797802909153;
        Sun, 20 Dec 2026 13:41:49 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm13326307f8f.9.2026.12.20.13.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:47 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:45 -0800
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/7] liveupdate: Make failed retrieves distinguishable
 from dropped files
Message-ID: <ayhLmfxB3vpBwNEU@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
 <796edd4ceaa5cf5a28403dab816c04c47754c4df.1795857773.git.chris@chrisdown.name>
 <awyHcLHeKAYz-8-0@kernel.org>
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
In-Reply-To: <awyHcLHeKAYz-8-0@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Mike,

Mike Rapoport writes:
>> +What:		/sys/class/misc/liveupdate/incoming/
>
>I wonder if we want to link this from /sys/kernel/liveupdate or that would
>be too much?

Pasha would prefer /sys/kernel/liveupdate/ as well, so I'll put it there.

>> +What:		/sys/class/misc/liveupdate/incoming/sessions
>> +What:		/sys/class/misc/liveupdate/incoming/files
>
>For instance, I suspect that 'sessions' and 'files' would grow new attrs,
>so maybe it's worth giving each a directory?

Sure, v3 will give each a directory inside incoming/.

Thanks!

Chris
