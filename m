Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727438;
	b=Vnt4r0HHGdpEx99vMQP33Q0peWcBKQPrHE2L8K2lKStA8e1EstTt8gvRVTb9bFZM9m8t
	 2ZnxYBhUBJaqNIIxG+blnoDwJrKClNywoSSRUNx8aESTJyqmGEu5Eu2FH/X6a9KHXokVT
	 6i1VDo/lkefDJDRb0erYzR02WKFalfjCef6iQE+YPk+oGwCX7S/UeW97exMmOtVNZXJiM
	 F//YwWXVYaablQcPjaDUWaD7JckWDZ/FbH/Fo0Th5VpDsIfC7s0Nq8RlWpYs9pGQsINoL
	 5lrdYMst9lq4nOHAwDBvMzkiAptXDcd9Y7q2/uWa797KrrMP9N3yXGgg+RYwYijEMRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0jlLk/PNv0kueoQdd1u1KpMQGVhRLvRd+PJdXwJbumc=;
	b=b9rV7+4Y1k0kXgVIyVysHAGCJRm+JYUzvBjJ8REKXor/vBhzMzerAvVW8b+mHk9atu2V
	 MoXsRHGI9SNd9xGfKlHPo04bSX8URSCnMOKd8pigqztuMPmrygyOv8nYipk8n+6QkHxVF
	 ZtYWwO1Qdc7MBNEWxb2sTY7xaRb4I9lBC7fjy645EIVnZZlBwECJMn+fTwu8D3hCAoeax
	 nrzKSUaOlHuSuqdJKxHc3cbpGuXUheNj3JgtAEYTK9PeXjrWHuIpy4v1rej7L+wua8AEC
	 H7BYI7MND+d6Q8Bkp/5KsQjhWgp+71A55xBe4Fq1jDM1PwoyJoSG2feCZC+WzaML5mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pgw1YGfY;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8B7606A337
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 00:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D8B7606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pgw1YGfY
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f715e64388so952635ad.0
        for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 16:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797727437; x=1798332237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0jlLk/PNv0kueoQdd1u1KpMQGVhRLvRd+PJdXwJbumc=;
        b=pgw1YGfYS/yO92s7oU6hnmGj/4TE9jJkiBdoNBC9TV4CCAMxvRCbpPRAqzsWZTkUqs
         mL88lf3PRpr2OLerrI/UarNY1Rr+ra4XY8UHByvBo/bFaZq9Qz0YpWSi6R7LSa2RgJMf
         2KcrNUWpb1ko5mUEk1ARuViNnUeDdNyxpfbZo4BmNyjCiIQGPc9mYNSWoKzsJeVRskhZ
         BUodh7IPL9TLreBwI5exmYe2/VaOwgfRKtZnnTa6o7Fnqe+ze9bPK9tko2kgcbpHmIeR
         d7nxAVNi/+2dTHKZqEITsGqGT8MTcG034Ia6Z0EacPca1X6Q6x5I1t9QnCb7qemuzIFv
         iUpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797727437; x=1798332237;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jlLk/PNv0kueoQdd1u1KpMQGVhRLvRd+PJdXwJbumc=;
        b=hO/b6KYii8+gh5SOVIu5O4SZLns+otrmyRnpFpOTkrOZbPWMiB7gpHGMFO55KgHUT7
         fVS9K7HR/zg0yHakcbbgye84Y4YrMXnu/FDzPCd+kCn0YhG5qVS8r4u+3S7XUf4uh1jJ
         pfKDAGC9e2r/LweYv6jMtBaeiyVP2LHxr9SlegDMya9hnExLMi2Fp/lGulcZom6ctNZ7
         BQDxmC2XgREG9CnEeJNtMLy6z80BXibSCWiiUyVz5FlHPDnK8fJZdHji6oUyDukiPlrP
         a2w/C7ZIyuLjW68+UJCxl/Ajq/3ceZwl9GvrovqkO3WnVet7or2MI2R3J7ocyc8HIwai
         6pKg==
X-Forwarded-Encrypted: i=1; AL+hErHgr4KDJ+42e2HzY4+R12adGzHltkhpyDyzFm9BRU27cWzOkWvHPVJCxxG+36hUs9m2DN0+RZ8ctt9wX+HXMVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsG9N3rVtcut2ABtQfYw73aGOemmOYQKiMosd2L2htG3mn0TC+
	kgtEDLbmNTNEOe8GPvQRkLF6QYN8y808lXkbv41RoKumu6VlbMvgZjdiVUDRn4aYlAw=
X-Gm-Gg: AZFdTZe4tSlXAjhwoJLZlF35seHSEm0NFuSbuWTIHqpAzt5oaRbK5+ILyaSwz96aWba
	Ki7l3T47Y+LX6swwzESJIiS9/uwRFI6HBu6pbM2V5xj10gaOvdzMbdgkeUJ8/CnD11YfVeE7G7Q
	YxC40jsbly+9aV6K9NJB4kkdbfcja3v+j2hiQIxKUKhvYxbRP0bzDh4nZjtlNXa3vygJNj8y52R
	HyJnqqSDbQk85Cd9IK9DqO2v9Eavv3SSHnO70Scr2MR0fin3FJqSGUlljPlOVs4cXnzfLB+5ZrW
	rBtklqoOBlKIv5DPMvBZ/K8Difg4nRBjUqYfa2RmTK8KBIerUiERsg7Yz9ZnX1BuwcI54+xZkmO
	Rfmx2K5i/5T+il5Zo5lABaMDPZkT+UnO/w8mQW2XtEdCut8CpxYBqWM3UA7KZq8AMRy6ojGa86T
	qPJJ2EaSVyd7ZpIbnKAHo+qZVEGycUlPwiPl+aYPHh7GVlIBb8r5hXWdzX6VXB+JVCJTvzopiUD
	8suzZ9p3ZKV+oMKGxSXu0jIypmoolr65s/NSsw7s7pg2MwtifcX3r3qGjfYCAZCoXwADeZ7M2Lc
	E/RCOsMxIKCqK/1SJH6Y2Xf8RFLVoTIRhE6rtYUZXgmBmIDjM5DS5LGL016GvB0b0cnvcX/B1ws
	ZdBvzAStJfTiiImTnbw==
X-Received: by 2002:a17:902:fc46:b0:2f0:60c4:9cf5 with SMTP id d9443c01a7336-2f590f09f90mr22061765ad.61.1797727436807;
        Sat, 19 Dec 2026 16:43:56 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52db2esm17237825ad.76.2026.12.19.16.43.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:43:56 -0800 (PST)
Date: Sat, 19 Dec 2026 16:43:53 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Vincent Jardin <vjardin@free.fr>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Donald Hunter
 <donald.hunter@gmail.com>, Nicolas Dichtel <nicolas.dichtel@6wind.com>,
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah
 Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, =?UTF-8?B?QXNiasO4cm4=?= Sloth
 =?UTF-8?B?VMO4bm5lc2Vu?= <ast@fiberby.net>, Danielle Ratson
 <danieller@nvidia.com>, Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH net-next v6 1/5] lisp: add LISP (Locator/ID Separation
 Protocol)
Message-ID: <20261219164353.19900be4@phoenix.local>
In-Reply-To: <ayccvAE0a1XrSQ_a@L30177.local>
References: <20261216-for-upstream-lisp-v1-v6-0-93df2392ef17@free.fr>
	<20261216-for-upstream-lisp-v1-v6-1-93df2392ef17@free.fr>
	<20261219151215.0591f141@kernel.org>
	<ayccvAE0a1XrSQ_a@L30177.local>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 20 Dec 2026 01:09:32 +0100
Vincent Jardin <vjardin@free.fr> wrote:

> On Sat, 19 Dec 2026 15:12:15 -0800, Jakub Kicinski wrote:
> > It'd be great to get a review here from someone with routing know-how.
> > Perhaps FRR people since you mentioned FRR in the cover letter?
> >
> > Is there interest in deploying LISP on Linux?  
> 
> I am one of the FRRouting maintainers. I prepare the LISP support:
> a lispd daemon will handle the related kernel LISP nexthop.
> Before I emit a pull request on FRR, I want the kernel side to be
> solid 
> 
> Of course, I do not merge my own FRR code, I will ask other FRR
> maintainers for their reviews.

What about interoperability? If I remember correctly Cisco had
there own non-standard extensions to LISP.

What did you test with? Linux to Linux is uninteresting.
