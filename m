Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375248;
	b=TCCDGisLa/cyfdfBRu8sO/s6URfvppgSO7lU1GlOszLggdDFSm9So1O4IM06c/H5gkQO
	 8C7Y5acj/Tx/eYEVMuEJxLYO58Ov4dLwTWNMev1jQzxrN8zHDWheUj7PtSHzC+mY2w2xh
	 7NaIhFFySY2ir1+VVhAHujSZPpT3aR8Npn3Ra/FfhZYmNpDteNHHSLXG6QqXqvyOuTMtZ
	 lQy5rFcysE5tk3Z3qEcX6kvTw1itzRu5iuljgNKljSHqFdeEP/YRSMO93QfMpSxHKnfNY
	 j0Vm1gctWsPs+nmeqnNTX8CI92pWelQXQq9UwICYovHFMQ18d5uCIiIISEL/Ui+HBJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375248;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=hpfFl5HgyOOmiuwprvOkKHb8ILFisHxWr2bvDEzdLCI=;
	b=sNfM0+CBddMAidlBMflDxNfkD5hGYopqwsIR8Dd95BMQSG8Ni0iLfiivAsl7uW1X2egU
	 ulXt+6gwuPGKLM/FPBx7Q1M2gHyHRXWwN75A21b7M878A0jz8dFrQIvGUcmvlUkhoLkC3
	 KvBHV7vP29ktN8VEXaue32KJWYt6483FxuMExl6dDY49ZYWQNZNt7trvb3m1YsUga50U3
	 j7Tb343mrLh8apfC+wDcuSVwtU4IZgG14/KE+Jufl6agk0wRnNMOaMvTbM1oqD+0SAlVM
	 IGcjmLfjKC9tRk64aX4+EfSQ8gpCTquR0+mMXkQZwFh6qL/R1MujIxVEaYIu+bxiD/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=queasysnail.net;
	spf=pass smtp.mailfrom=queasysnail.net;
	dkim=pass header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm2 header.b=MXwAa5Qh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VYtrZEwI;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE052606A321
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 22:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE052606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm2 header.b=MXwAa5Qh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VYtrZEwI
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 0BE3BEC0627
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 17:54:07 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 17:54:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=queasysnail.net;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm2;
	 t=1797375246; x=1797461646; bh=hpfFl5HgyOOmiuwprvOkKHb8ILFisHxW
	r2bvDEzdLCI=; b=MXwAa5QhYWyjLMQCHVcmvDv4J3Lk5tsfdAw9ywqKmW3Rb1TU
	Ws8RKWvCJ4KCS66GTigwQ3d+99XDEw6vpIrlEErU45sDZ9257Uz2/2rA3KnWB367
	EXawlzJK/pipLkXQ7gDW/FoGDBJ4y3ID+ZfbI+V0Wx8shJQCHIsCOfJL/DTdXs4U
	JSR+VlwaqhePH+qoWjQav8u5uOR8ixe2gfZ75zDtGUkXAMMdk3vX75BT40HUpyzZ
	MCcDkUCHGZ5uvkdYShtpjZO/GJR692Gc+BpOihKmqwI3/51vM0qrQ+y2niIAGrt2
	Pvm5EtkKDp8h+6PTcts+IVPJSmqxZk15JrU3wA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797375246; x=
	1797461646; bh=hpfFl5HgyOOmiuwprvOkKHb8ILFisHxWr2bvDEzdLCI=; b=V
	YtrZEwIXggRYHVzi/QSBHhG8Y8OIz3mAwVeyHLPN7273i7EKhVzwepm4pP6lSWPX
	j7JD/qiklvC7YJNB+ERcSEBslkSsf8ffTRXZ/5OT6QP5Eoh88pCNbrHw8WUVhkSZ
	EhDY7pxPlOw2l9hes9+Vzfe+f+py+DE72TaFAmdVxWCvj8YnVcfnOhITmFAOfrUt
	lqFX1GDLb6Dt3A3xydj9L+cwrHJ2f4AKmYKNPP+7qjTXMvRX8+sylE3oWwaQUq/q
	UAkyXsEWKM+0TpHkpralxaDMNAz1zzJhbMvR01fx8tttRbj0SDtHCdZAcSGAKZ2B
	tMyOdfZMUGps2SAXEqS0A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=queasysnail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797375246; d=queasysnail.net;
	mf=PHNkQHF1ZWFzeXNuYWlsLm5ldD4=;
	rt=PGxpbnV4LWtzZWxmdGVzdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:kfQPdDGiAP8LZGZQRUUmpvrDro139VWtErjBnipmo26cW0p
	ZcgmZ86d0cjv7g/uGsU4U2SCb/B4qjuK4OeF/Qavcp2KxTSMMTDUCKeHQf12b6Kl
	lrIA/cMEcwp3NNs6AzYy7uwUpGqr3WMeHEWTd28+R0AX4it6psFAkA0iWGPzsbVH
	wYD7zqBFCPAM6VW3zbBOS9Kr+Ev42i06njY1hev1guCrdZXPaiCMsQeKTAUNHV23
	vPa784hTxCtHLakCN0CUpW5vvli+rhL+jij4gHD9umlsGXN70GheDq95HzfoyY1k
	OjgD1J+kF+mD02qzzD68oijB3LZpFHne16xm8gA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:m2ulumeIuY6ZVBN5TVmX0K7IyXcIMMbtU1mt4X8ZN9g=:UbACChUAcBn6DJB9ofhLzL3IbZTg4X5CgJTWXwrrx50=;
X-ME-Sender: <xms:DsUha2jvKNIMql2EhQhYAjkjSWqSfKP4czP2loslfN21YjSg6msP3A>
    <xme:DsUha3_dnWIj7md7Qo-67tqktEJzSMjeOL06tQe2zQQDdbmWcmatpC_VxdIdfmVfa
    8VgGy--4NzzrTNHC2U_mTvXqmOH2TjMm9iyFciGxFvWhZN7agXyqSMT>
X-ME-Received: <xmr:DsUha-Zu-AOAMmSZpkV5m9johL6ZfcbCbFDcZzXbYZUFM82QLCm-1wtARmw>
X-ME-Proxy-Cause: dmFkZTFQ3UoHWExpsODPPY3YacXXqZ/gnxGlgCjntIUoXRaTHMw3z7YBEToNRtHgny7cBY
    PYjxUqkBuAIgpibrGWuh0Z28P3PD9kTJnUnVnT/tUEKVSrf/J2upJG0FZGJlTKtyEBnHHi
    XZ+JD7waa5oRFRzKl922u/9bdvloQDH10JK7QBH/bUTiCqidIDbCGT7zngH9dXLMxWVmYy
    qdMZSxpnazQ8BIqQlOEE9OrsTg95W2Rb7eYThcxUGIqejpx+Tp4cC+trKepKDmN2FjzjDD
    J8EFxSrjjYzHF5gbT6I4Zed5tA3yRDxaFvINYU8ewUYX2dj42lCVnqnhc7mPHdrqY38afc
    2PVBC+RcnbA4N7kRiO5j2Hy9fr3fLg/Rpf0pCQD5pwmWw5T5005TcnGAIhQQhpCP4Jd3Y7
    QsUZGK5kSD471MPtLcyjUqSTR8q0ZEoM2InEgbhhwYpHEzPFFOLA6AtmNdOFy9s7pB4gYf
    +u/19nCtL7ZJjQiDljp8FN0NLtInG0Q6DuNObVjdcZGv5AzgA//0iUd9Q49bBWY4NZhRti
    UfPaG5Nc2PwVu2C2BItqqzot+6nlJHli8zJb9yaViX3a5Z9UrFiMdiQYXtWTnzy01r5Gip
    jkzPxWuTc1T6EVACVfWvCYE/QWrWwXxzgl7TJTKZrtiLPjFY/Pp/4gnVXQmQ
X-ME-Proxy: <xmx:DsUha9ul80FnX7SQYOo3KcubYRQ-Yq0v02LLVgqaXeDPgcmdHZYSmA>
    <xmx:DsUha6kCmoVmJ8UXMcExW-KUsm90rf9rWxWdswHYQV20NAN0pWYwkg>
    <xmx:DsUha9y2B4wFDK3jQKnvYPJwV3RAHpDKrtRTGq6fsGLDRNueo7aBRg>
    <xmx:DsUha-wfRKsLzOMXCrpd3pUbISGVEUIUibX0c-DtctkGwJ40onePoA>
    <xmx:DsUha0W9fbobd3VUEN0vnOmnEPVeHQzSsH_Os1sUUBLhE1MlAsUG-ARz>
Feedback-ID: i934648bf:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 17:54:05 -0500 (EST)
Date: Tue, 15 Dec 2026 23:54:04 +0100
From: Sabrina Dubroca <sd@queasysnail.net>
To: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Cc: Ralf Lici <ralf@mandelbit.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org, ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: Re: [PATCH ipsec v4 1/2] xfrm: advance the route generation when
 policies are removed
Message-ID: <ayHFDLZ5x4ILfdEN@krikkit>
References: <cover.1796810617.git.ralf@mandelbit.com>
 <6e2fa09f775662abfd36f301c1946fd8dba1ad61.1796810617.git.ralf@mandelbit.com>
 <ayFWqb2CbFa7azzv@krikkit>
 <4ebbea89-b7ea-4555-83f5-7d060961abb9@6wind.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4ebbea89-b7ea-4555-83f5-7d060961abb9@6wind.com>

2026-12-15, 16:55:30 +0100, Nicolas Dichtel wrote:
> Le 15/12/2026 à 16:03, Sabrina Dubroca a écrit :> 2026-12-09, 11:37:52 +0100,
> Ralf Lici wrote:
> >> Only xfrm_policy_insert and xfrm_set_default advance the IPv4 and IPv6
> >> route generations. Deleting, flushing or expiring a policy does not, so
> >> a route that a socket cached while an allow policy without templates
> >> matched its flow keeps validating after that policy is removed, and the
> >> socket keeps sending in plaintext although a policy requiring IPsec now
> >> matches. xfrm_policy_insert also advances the generation before
> >> unlinking the policy that the new one replaces, which can still be
> >> matched until then, since the new policy can be linked behind it.
> >>
> >> Advance the generation once a policy is unlinked by a delete, once after
> >> all policies are unlinked by a flush, and after the replaced policy is
> >> unlinked by an insert. xfrm_policy_delete also runs from the policy
> >> timer, in softirq context, where the IPv6 bump, a walk of the FIB, would
> >> run once for each expiring policy, so leave it to a work item, which
> >> coalesces the expiries into one walk in process context. Until the work
> >> runs, an IPv6 socket can still send through a route cached while the
> >> policy was in place. This also applies to a hard XFRM_MSG_POLEXPIRE,
> >> which goes through xfrm_policy_delete as well. The IPv4 bump is a plain
> >> atomic_inc, so order the unlink before it. Socket policies
> >> only apply to their own socket and are left out.
> > 
> > This looks correct, but some comments:
> > 
> > 
> >> @@ -1589,16 +1608,13 @@ int xfrm_policy_insert(int dir, struct xfrm_policy *policy, int excl)
> >>  
> >>  	__xfrm_policy_link(policy, dir);
> >>  
> >> -	/* After previous checking, family can either be AF_INET or AF_INET6 */
> >> -	if (policy->family == AF_INET)
> >> -		rt_genid_bump_ipv4(net);
> >> -	else
> >> -		rt_genid_bump_ipv6(net);
> >> -
> >>  	if (delpol) {
> >>  		xfrm_policy_requeue(delpol, policy);
> >>  		__xfrm_policy_unlink(delpol, dir);
> >>  	}
> >> +
> >> +	/* Advance the route generation only once the replaced policy is gone */
> >> +	xfrm_policy_bump_rt_genid(net, policy->family);
> >>  	policy->index = delpol ? delpol->index : xfrm_gen_index(net, dir, policy->index);
> >>  	hlist_add_head(&policy->byidx, net->xfrm.policy_byidx+idx_hash(net, policy->index));
> >>  	policy->curlft.add_time = ktime_get_real_seconds();
> >> @@ -1695,6 +1711,7 @@ xfrm_policy_bysel_ctx(struct net *net, const struct xfrm_mark *mark, u32 if_id,
> >>  				return pol;
> >>  			}
> >>  			__xfrm_policy_unlink(pol, dir);
> >> +			xfrm_policy_bump_rt_genid(net, pol->family);
> > 
> > Depending on developers to add this every time they unlink a policy is
> > pretty fragile. We can't simply move it inside __xfrm_policy_unlink
> > (at least not in its current form), but we at least need something to
> > prevent us from re-introducing the bug because "oops I forgot" (yeah,
> > sashiko would probably catch it, but ¯\_(ツ)_/¯).
> > 
> > It can be in a separate patch, but then there's a 50/50 chance that it
> > never gets done.
> I agree (I hesitated to say so).
> 
> Maybe a third arg (bool bump) to __xfrm_policy_unlink() would do the job, so at
> least a new user has to ask himself which value should be put.

Not bad. And a big comment above __xfrm_policy_unlink() to help?

Another idea could be something like unsafe_memcpy() [without quite
calling it "unsafe" here, but some suffix that says "this is a special
case"], and a dummy argument to explain why this case is special and
doesn't need to call the "real" __xfrm_policy_unlink().

-- 
Sabrina
