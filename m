Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465262;
	b=iaFcN99uJgSlDZtfk1L0ggK0WEZaJuAN2u8Nu/PzvpR8ePEi02KzUR7N7fOhl9vTajUr
	 HsqqqRM/cXhnaL2sn+PzMFec2FGEbUDjfWRrSVRm4jjFcZIOR3qPguE2MofkxbRIliopB
	 Kcjh2hwRVJDLA7z422TaLdnILDzcTvW38/EIa7megJrO4fEHKrhKEmTSW9AVH/ysgi4v3
	 9U/Gdk2j/295kKZ7FsRssMcTzdzf3qlccia393lgtjn85lHtqiQ+65W33YcvF23Fsv8/2
	 4Hc5DaeAdSxUUqSO2qMnGjXcdh+pZB8fqNsUV1cwAet5vz5lY0WTRi+n9L4HbVp7luQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mUfd9+N+Qk4rLbfeEh4CRqAlrDT3oYb9HYu9HbFFWwY=;
	b=oSR/q9IEXRc52aRGhtKKVGLWyieE0/Ymx5KtbVcZ9IZqvckCh4k0CjEmYxF/PzfQc8Za
	 GCUKQIGD1x1en4Ag0kLwRe5dYtRxYo5dlrxyX8TbFW5ZRxrJfFGYys5ZA944K/TsGGRq6
	 7bliDYvmyDmk/uAPHBVQjXcKTvfdf5awnSZLEdrGRxKIMYslaeO31LKTSdn5uGSOSnOaJ
	 IvDD/QxOrlEU/ZLJixT+oAmKTkoScKIr6TijEQQIilfFhMFhf4UdMvtczhSisiC+VlgHv
	 4eG3185GMivIjVl9nNw96NX4oT66bQaiGtbZ59tLhsck7d2K9x4FK4grNCrjzORWZsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p82xZzjY;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD740606A320
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 23:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD740606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p82xZzjY
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536778a8137so3968601cf.2
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 15:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797465261; x=1798070061; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mUfd9+N+Qk4rLbfeEh4CRqAlrDT3oYb9HYu9HbFFWwY=;
        b=p82xZzjYRAj6tKQRLml/VVgsolioExiA+oo0pZNlwMsepO5nncLlXENDZ+fmB1LDrI
         kpN446LYNaoKcvyidJ/2AY281F3wDss9b+Hz/c25dgYrnr1y8S4DkILuwrS48AXufVrt
         eq+hsOJr618mPppAhLdT0Te9HJgYcyQTDuL1CFI8/HtgT2BLEJtHM3xVIjX3h/Zb/A4x
         zZeEq4vUMOIZ3SLqo4+/Nbsr9/I9INMcDcdQlpeaTmpbOZ3W+0S558cBiPX3IKeAZ1M5
         rluVFfpqu2zmcPFI8s/xS73dwM3jQgsplC/9OdaIXNMQi45ruJJF/JoW4u0St72N8AXK
         0vYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797465261; x=1798070061;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mUfd9+N+Qk4rLbfeEh4CRqAlrDT3oYb9HYu9HbFFWwY=;
        b=2o9cE+GxNEb+Njb3wO9NxKmyiQcxIZ0axj3fVUgyd0ODxOBeXKxkumXVefxaWj6ukZ
         iEKhnGp1C6REQuSDLeM+vgc6Wvf+9j7GEtHvxvQfypErxOpte2jSRrP+42L7RWiZxriX
         r1+v9TeBrEvcK/DpkpGJYFyGrcTwYW5wVaMpKacm7lrPDVRNWibRUVHMSQ89EnxRi5zU
         MzIsgPdRgLHumxEJMJVK16E4Zlq1fVBSvulstdMMK/rMUKhZpbxNWKxjcjrF45yTHp+8
         04vhw/u32Rf4w45k/gGDNQp1PaDUGJH/7VgmmJg+lJItTF3o8NB4BYoELBm+D0pO1SuW
         92bg==
X-Forwarded-Encrypted: i=1; AL+hErHNnvqeEOmZjGIQwNe+VqRqPJXq+VDPjGyMmclO26dcLSS6YW2a9NB/vTMQNy8VmXY3pmiLkqJ421/la7uEfrE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE98C0i3nFKjT3PODD3GFwOee0ulRQtih/aDpEO1tuMor3slnvV
	oQNBzffVAAqCcZTM1jV44mqoXGoqdv3Vt5Vp9+SY3fImlkRdb6D99DItw1iSE8l6f6z66JWnFNr
	7xmzveX4m3A==
X-Received: from qtbr22-n2.prod.google.com ([2002:a05:622a:e456:20b0:55e:ac48:19b1])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:e9ce:20b0:560:2009:6b1d
 with SMTP id d75a77b69052e-5603ffb4bd4mr49819211cf.62.1797465260451; Wed, 16
 Dec 2026 15:54:20 -0800 (PST)
Date: Wed, 16 Dec 2026 18:54:19 -0500
In-Reply-To: <20261216075109.3546801-1-poros@redhat.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207120849.1074905-1-poros@redhat.com> <willemb.22ba7af449c65@google.com>
 <20261215095452.3030986-5-poros@redhat.com> <willemb.29c24fa1ebc7f@google.com>
 <20261216075109.3546801-1-poros@redhat.com>
Message-ID: <willemb.2d67bfc82993b@google.com>
Subject: Re: [PATCH net-next v7 00/14] dpll: add a simulated DPLL device driver
From: Willem de Bruijn <willemb@google.com>
To: Petr Oros <poros@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Petr Oros <poros@redhat.com>, netdev@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Jani Nikula <jani.nikula@intel.com>, Vadim Fedorenko <vadim.fedorenko@linux.dev>, 
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>, Jiri Pirko <jiri@resnulli.us>, 
	Ivan Vecera <ivecera@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Petr Oros wrote:
> On Tue, 15 Dec 2026 20:32:58 -0500, Willem de Bruijn wrote:
> > The only concern with this is that until now this requires two hardware
> > devices, while this series opens it up to pure software. And with that
> > no doubt to syzkaller reports.
> 
> Agreed, that is the part that changes. With this series alone it still
> takes one hardware device. Two dpllsim instances cannot share a clock
> id, the second live write fails with EEXIST, and every other DPLL
> driver in the tree needs its hardware. It turns into pure software with
> the netdevsim support of the follow-up series, which is the combination
> I ran.
> 
> > I'm not opposed to a small follow-up to avoid a full respin just for this.
> > WDYT?
> 
> A follow-up works for me, thank you. I will send the "depends on m"
> line for dpllsim as soon as the series is in, so that it is there
> before the netdevsim patches.

Sounds great.
