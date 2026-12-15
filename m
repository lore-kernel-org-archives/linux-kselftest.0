Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352234;
	b=JOo2SI8a17OjHgmHKPe45M1biNqHEoS/ocKamoEViPQT6avoKuCtg/+HWnqTQqglDlvM
	 ten7fkIatavcq1zxoXdz96DuhM5tII0tMNH6hyKbaAFKO0ZxAT0nA8bpURt7KaeqeGzr7
	 P3xDsGWwLJn8NlsORgQpzFE8BpT0PbIkC4xELDyL13u2jAN4DZkJ46G3lW0ayy3k8VZYy
	 fxPZebpxpAH/x5sEtS77+RV/w6XiLlkddRqjzgKKJixJFPQTa8Sy7xJkzK9XLcgfFiWUe
	 sXcDROEgXosmy96otSF8sI5+L899fwcOjcjI5I0gCK36vRk31EPsPY94osupauR7atA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352234;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=fN3sl/tHQ8miF0uDFy2sHaHsPUoigzlOkbCcZFTb2dg=;
	b=tIUtaKh6ghZaehvnsduRKRg4Pk/QEpOj244KoJYzKpm9ke72Can3Niy5UNDBrOy1Xw2l
	 9U2xv4wXYIVNz8gZdU1EwonqGqQKgx7m3xVzWosOnyQlbT3PomKUL5EWBk5oB3B/m6+XL
	 TJfMBM5DqWxAm0mJ22QfqLXo7U6NYzuB7Iw/GhrX260aTS+xeDmjWPNIIKolFiXlj/UMm
	 +GKB1/CWl4j9rY3PwN+G0gCgZ+uFC+eLaAMl5KI0uTvWCO7xZhFdGoo4pPTNCWaqs8jWx
	 ZbJxh1hmucRdgP146AsZLcYxgx086su02UKFdzX1sJ2HXE4FA64xNVeza59L3kYkB2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=QN+6dcy7;
	arc=none smtp.remote-ip=195.10.208.62
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org [195.10.208.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B44606A31F;
	Tue, 15 Dec 2026 16:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02B44606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=QN+6dcy7
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jpjFq2MBbzKnXr;
	Tue, 15 Dec 2026 17:30:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797352223;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fN3sl/tHQ8miF0uDFy2sHaHsPUoigzlOkbCcZFTb2dg=;
	b=QN+6dcy7ORa44q1HK5z1ZMzVw8NZCDm0ZVu4rx1ABHHGjzwDOqzVLxYg0bmlF9EysKTCJf
	/NL/83Tz4Vg3wmCjToqEr+YELlnd+CgKgcR8EKLhNojkX4061DVHXW/pj0q0hxZzyj82xJ
	BHKHFfP4DGhPX8BbF6N3l660UAFMlhnSmiOeaIYmy/sfTu2BREElh6rYI7kxMiG5OQNTro
	bOGx2evkrPNh/ei72MKE/6o/Kz7OxD2yJxMJGsqH2bsaiVSl7Wp/wue2cF85cfIOMUhyWi
	emsXyZ83s++SFNAbSAAMSDJZnm9hDFh1ABpqa4AnEvSuj+Dzcj3D2N7AVMHHuQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: Re: [PATCH ipsec v4 1/2] xfrm: advance the route generation when policies are removed
Date: Tue, 15 Dec 2026 17:30:10 +0100
Message-ID: <20261215163012.1029849-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayFWqb2CbFa7azzv@krikkit>
References: <cover.1796810617.git.ralf@mandelbit.com> <6e2fa09f775662abfd36f301c1946fd8dba1ad61.1796810617.git.ralf@mandelbit.com> <ayFWqb2CbFa7azzv@krikkit>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jpjFq2MBbzKnXr

Hi Sabrina,

On Tue, 15 Dec 2026 16:03:05 +0100, Sabrina Dubroca <sd@queasysnail.net> wrote:
> 2026-12-09, 11:37:52 +0100, Ralf Lici wrote:
> > @@ -1695,6 +1711,7 @@ xfrm_policy_bysel_ctx(struct net *net, const struct xfrm_mark *mark, u32 if_id,
> >  				return pol;
> >  			}
> >  			__xfrm_policy_unlink(pol, dir);
> > +			xfrm_policy_bump_rt_genid(net, pol->family);
>
> Depending on developers to add this every time they unlink a policy is
> pretty fragile. We can't simply move it inside __xfrm_policy_unlink
> (at least not in its current form), but we at least need something to
> prevent us from re-introducing the bug because "oops I forgot" (yeah,
> sashiko would probably catch it, but ¯\_(ツ)_/¯).

Agreed, I tried to keep the patch contained initially (given this is a
bugfix) but it grew with revisions and now the unlink+bump pattern is
indeed a hidden contract and is also duplicated all around.

> It can be in a separate patch, but then there's a 50/50 chance that it
> never gets done.

Sure, this also lets me address some of Sashiko's findings.

So for v5 my plan is: __xfrm_policy_unlink itself advances the
generation when it unlinks an output policy, as only output policies
decide which routes get cached. The IPv4 bump is a plain atomic
increment, so it stays inline, and the IPv6 one always goes through the
work item, which can be queued under the policy lock and from the timer.
Insert does the same for the policy it links. The callers in process
context then flush the work after dropping the lock, so that IPv6 routes
are still invalidated by the time they return.

Nicolas, with that, there is nothing left for a caller to choose, so I'd
rather not add the bool. A caller that forgets to flush the work only
delays the invalidation until the work runs, as for the timer, instead
of losing it. I'll state this in the __xfrm_policy_unlink's kdoc.

This also keeps the FIB walk out of xfrm_policy_lock, as Sashiko
suggested on this version.

> > @@ -4318,6 +4352,10 @@ static void __net_exit xfrm_net_pre_exit(struct net *net)
> >  	xfrm_policy_flush(net, XFRM_POLICY_TYPE_SUB, false);
> >  #endif
> >  	xfrm_policy_flush(net, XFRM_POLICY_TYPE_MAIN, false);
> > +	/* Before IPv6 goes away. A policy deleted by its timer before the
>
> I'm not sure what "before IPv6 goes away" means, and why we should
> care here. It's pretty obvious that we need to disable the work when
> we kill the netns, but this comment is just confusing.

The work walks the IPv6 FIB, which is freed by IPv6's pernet exit, hence
disabling the work in pre_exit. But I agree the comment doesn't help so
I'll drop it.

Thanks for the review!

-- 
Ralf Lici
Mandelbit Srl
