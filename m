Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060421;
	b=QwIhO3EaYPuL6AQt267tyfuaDELFDiKbR8UAtmWncUizo2pggu8kthBYiWY/clCmuPXH
	 sudPozhq6ghy3RRRu04s+IXNAYlUzenmEElVduFeuyesR0Ni1zuh52SCul9Kj21O4/pIz
	 W3uJ6P/sLs/Hf2YeiFqtyt9mXc9oFd9YalNz7oh7q0ZaARYKT3GvbQgU4LPf+36svO8FC
	 OSqw0BxhMkrpXdjI7CrTlPvO5W+J035tSLs67Uqtz7aqsEuECvwVc0mBk9dxH2LuW30mH
	 FN5uQg5i6UhMj+ep0BK+sTaT+yV9jZszpo/WZOriRoAybcstRXoGCWQ+l9Rv/ZnkcwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NXMBCJvIwY7sUtYl4UPlAIFgSLGSkMC+d4cfM06JQM4=;
	b=0fl+CJsJp3ft6gb5+BkJu4lA+DQMqMyMHaQ2LQRTua3XF6pVfLjolz2wmefViATMC4B+
	 PEZ+dbWiYYymFpt6B75g9Ntq5t90TlismMMKuIAoxFJ9y/9l7cJV6i0Fgun+ZO7PbqLT+
	 sm88zOV5aEUd3/jrGIuSCpyUoAYElZpxUVYC26/LGyPZOzgc3tDc2l+WV+wA22v12EiSn
	 n8xloVf2s08Grdlk/E3RY/6Jtmj4x4IqJsBCntDMF5EX1z7E5lgVI2Z7OwO0Q2h96H3gH
	 2ccwAF3+OXfVtteoYG1wrTmzuPv1Vujdu9fQXVig59sQT9LV6w+NO/Vp2IRuLStxBow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kb6dZRSC;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BA7606A327
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 17:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57BA7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kb6dZRSC
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55d30c054dfso105116681cf.0
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 09:40:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060420; x=1796665220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NXMBCJvIwY7sUtYl4UPlAIFgSLGSkMC+d4cfM06JQM4=;
        b=kb6dZRSC0rY3nQfUUro7uotAB39OrWvfLVGUMWsmmtJbO2HCW0FGahmCeYlwvuBAyN
         Z2c+u9ZdOxZXBvVryZFfhrW+UK3J8lYfirXFUDu6muKESjRzG9d7as+VeRr/WuU+f3Yh
         lOpgcO1iaWeU4BCn9mtGcv3fGwIgNp/+8ulDJnrS5PMV3rj1qFD85KLQMJzfVP/lSomN
         Sg2/KmyUI7ctK+2Im4bNjOk+nsFIYMObAGQbg+fMVCWX/Ou3L2q8kSeJGBfxEcsh2LU8
         rEo3qnOS6iwf6G3LVW4zkzMtx8qAz2GX5Yt5xxVNkWObuaPdNG22o/qjJGq+wl31cT2R
         J7pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060420; x=1796665220;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NXMBCJvIwY7sUtYl4UPlAIFgSLGSkMC+d4cfM06JQM4=;
        b=I9JoXsT5jf4jYxw84h81C8UxiubSZyO0O1FK9xjf1GK8MaXm+0GwkN97vRZtvoUtpH
         6PDgYaG4Y2PJ5cf8wKvpjPk5bxAmjmMWB9EusyleRMxSwfzemimd3C/A+aDckayHLY4Q
         RnUysYnW2w3AXqzpPTBALSvw91eZrc/RyIh5+mYEwGAV8hmXFzqeTzFWKQmzCpyCMW3G
         KcaeNFCOEz+bNoENGnDK2xUX7oRoKsDHyk9JYabWW7VwArO7bzDaEtcvGhf1biN3JQc2
         igZyzz0hzT2bvP1Xi+1e3cScpuHFlRn0J5wiiQnA8vBJOn2DjL2rMfAbLEBSnHsLFil/
         IivA==
X-Forwarded-Encrypted: i=1; AL+hErHd+5d/GvZPsKdVu58m1+EIU7yjckMkPl5QbH+Htvu4yLypmj6oplrHd/yQg+aRimoHQofc4sBwddkDRXuGu1A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3dtNS5D6drdg9vjDl3vrdmxrMflkpEviwTZ7W6WWIFTrzedGM
	S4UDtiwq+R4Oxg5IpLwqQe6GjkgvLjc7Rd1FmHOkeaBhtKAsZVzlhMEb
X-Gm-Gg: AZFdTZf0zYFzGh40un5md4LgqZGB9QAfPjY6o6UBW1oUTnp3vvCyGvOZv34movI0QuB
	XK/nCL5cW/zCbrbf5s6OJsxbuyNqufAZIwEsXMTElIVC3Pxm/1+EGqBHZP8c6Sr8Z/YSGkjFGXy
	UMTz445jJlLVX6M7zNyVn/MuB1oJWZK23N+Fs2jU2iwXlCyViHHt82yxUP/fRhVIbyYXisKoi6Y
	ICk22/OHRwLzZvBKuKAWg7g5Rk2IsoymxlSJxjw9TR7S6fZ1CcAZm/Y+3yIZneBQGDVL9ubfbeq
	osMP27OtQ2IJrXwq6Hx51MPW79ak66/7lH0veID40xW3ybYGU0OYFoEk7pnoKCMWLYgW3Uxx6Y/
	ivYnrqQLsZytTGzOLav6eu0W/tsIUO98QA3mr0OMCRc96+VMhaKnL0MExBg/wobOgVBoZRs+3IG
	W8QMmDjrrtk1SXvxgIECj/SJJ94RTVLAWoV3wSHPIcnNKvkz4+8/Y/nG84FkkGpBbIYJBQ84Oze
	pr5m5eW3GXE5cOGXnpatF19KXekq0H+He8WncjV+RaOoR9slUZi0zYA9x6ZNy39fM/tc8XJs36u
	x4u049Qv7/dQb+AbZ0SVpPIb58u/RsPcjJ9BPLDqXPdQkPB6lDNp4yeVvsV8FDF2Fa1dqCFnMDA
	6jGnl
X-Received: by 2002:a05:622a:4d93:b0:55d:324a:81f9 with SMTP id d75a77b69052e-55d76a194a2mr674637341cf.41.1796060420029;
        Mon, 30 Nov 2026 09:40:20 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dc8895beesm110018021cf.11.2026.11.30.09.40.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:40:19 -0800 (PST)
Date: Mon, 30 Nov 2026 20:40:17 +0300
Message-ID: <9703937a63f083eedc4b9cb15231f32d.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] selftests/mm: skip tests when FOLL_FORCE writes are denied
In-Reply-To: <d525bd1b-8fe3-4ae1-a878-070a51c7df55@kernel.org>
References: <20261129040025.37113-1-ndokutovich@gmail.com>
 <d525bd1b-8fe3-4ae1-a878-070a51c7df55@kernel.org>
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
Content-Transfer-Encoding: 8bit

Thanks, v3 uses bool proc_mem_force_write_allowed(void) and caches the
decisive probe results internally:

https://lore.kernel.org/all/20261130173950.41003-1-ndokutovich@gmail.com/
