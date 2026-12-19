Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722033;
	b=b4pQOW3o2CtupzGkLFTUEFWTZ15oJi3RJE4EyjngfGgmmgWdvYm9jIkywMwFpAChIn6R
	 yhP+z6pypyftOeH+GotsJDuKVMvNBNZZFr2lGC2l9Ca8odiQDW9pvWfNDOMbcLSzaQhhe
	 N4IZFpB4oPBOw6mdp9Ss0cxSeu0TOD3ShHye6uQ3xfThcu/6oGp/+ZboFN+DtLY3VWwe+
	 1ZqIIBvqq2dATtwl7IZF08f3YHwuZqMWni9zCk0osaY5bvVRZlepXx++ROcifTqWtzrIy
	 uoPkwHBlZy3KAh5mc8CxFc0zDSFmBfUlnL+AtazHjrT756UJglneo8fjp0aHem7KFrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722033;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=F+OC8VXgoJ6iUCwYvjPv0g83acJlI5qGBS6l12WCj88=;
	b=LmxTF2M12fF3ldC1fJhq67vOCqr4t51mEMfgFEd1ytkOKtnadCrhIDbldXN8Gp+lPwRs
	 b1F5i/rUkgQmQlNRhY4xZ5HOOZoLCKKA7CK3cR3AMrVp5befxwhe+u9gnM6nO4IFxM2nk
	 t370bUJlkg0mCA6MpurrQyzqrk89wUGJPMPeUofB5qsiQKCkNGmXJ3l0dSSaToKkDJBb9
	 b8IyRBo2AcAv05obbDZNCaSlxyM/DRtfQjWdLHbBmwoOCoy1b/sXwu23Osoav9jbHqcy5
	 RZYCqGRepqBf4/Yqj17JvgxmqXuC8RPk7IdH6TNtkfJ7IvrM174LkAe96sNbCAp6SRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNQXzjlv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F6B0606A32F;
	Sat, 19 Dec 2026 23:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNQXzjlv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CFAD1F000D9;
	Sat, 19 Dec 2026 23:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797722033;
	bh=F+OC8VXgoJ6iUCwYvjPv0g83acJlI5qGBS6l12WCj88=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=NNQXzjlvfNxj9xQ/No1nVHvsFlLe0kLDfZK2okZl+pcBlIEMtCNP7eS00tqoZdLsk
	 vMB7BKzU2/4/ss0ROYCcpzvZekJQDRo4xowq04WfIBTHtrsCNVyfLWDeTEwxmTs2Vj
	 La68BSj8lhMN2TfNgJ/YuCU3LsJFlWDCqgLsfc1AGclQ9BwjkYofVlsD8SYDL/RZ0G
	 W8GUBdsdghYbR7j3KabFF6zMsbXA24Hb5rRZhzJEBP3JFjSl/Jl5IotT78E51MVYaH
	 U8vk7NZsV4dCLv3Cm3RgeHmtLocHZE3EfhjTuiPdvBtqv80G5L9om8bHVWLUaB2o9g
	 H0OWQlSBzMxyA==
Date: Sat, 19 Dec 2026 15:13:52 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Cc: vjardin@free.fr, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Donald Hunter <donald.hunter@gmail.com>, Nicolas
 Dichtel <nicolas.dichtel@6wind.com>, Simon Horman <horms@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 =?UTF-8?B?QXNiasO4cm4=?= Sloth =?UTF-8?B?VMO4bm5lc2Vu?= <ast@fiberby.net>,
 Danielle Ratson <danieller@nvidia.com>, Willem de Bruijn
 <willemb@google.com>
Subject: Re: [PATCH net-next v6 1/5] lisp: add LISP (Locator/ID Separation
 Protocol)
Message-ID: <20261219151352.1a56920c@kernel.org>
In-Reply-To: <20261219151215.0591f141@kernel.org>
References: <20261216-for-upstream-lisp-v1-v6-0-93df2392ef17@free.fr>
	<20261216-for-upstream-lisp-v1-v6-1-93df2392ef17@free.fr>
	<20261219151215.0591f141@kernel.org>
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

On Sat, 19 Dec 2026 15:12:15 -0800 Jakub Kicinski wrote:
> > +LISP DATA PLANE DRIVER
> > +M:	Vincent Jardin <vjardin@free.fr>
> > +L:	netdev@vger.kernel.org
> > +S:	Maintained
> > +F:	drivers/net/lisp.c  
> 
> All the files you create are yours. At a glance you missed
> selftests and docs.

Ignore, your LLM added it in each patch, sigh.
