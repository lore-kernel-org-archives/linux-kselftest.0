Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796938913;
	b=qqwd9KEh2+bM/bjVeeGA1cKuevCH6Dzb5kzOjDKuPipwgHfMgylbCgK9MY8qWurUtciA
	 qriHT5gidfZOb6ZA/kvqHfcSnhc2IEZVSOu7f9ooweJsw9V41AiKvfC+5zQzRUVwbG7UD
	 9Z6UuOKWuDaqLdCiquSUbX9Z8JJlc2ORb4RSVZs2NGqgamGB0TjFn1Ucm4WOKLFmWJHmj
	 HLPzbwWepUwkjNZkqbW97dwm5ivWUNDnDwT22maWYUjuxe513CzYuaYvzQrX7LFa6XRHI
	 AhAGvGO1KsE6+YMi5JppEWM186r6ms8+1r+Z7P43LxmqyjSUgl/sHDFsAsAwohogY5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zmtBkKfRMGhN6cqnV7fGB4S88XzQJL6g/EDzdaRKcUM=;
	b=TzS0UsZdfHauxz/SGKS4AInvo64aPdF8CoW5OL88VWCwryYeo99unGYbVnAu0m9VdJyT
	 03KhKvD/Azyw8NpK1eJ3+uCjPm6Uzadla5QawacCRakTWgw/TIdHH0Q9xX4QDeSbbhdqt
	 ofM+4ZFBOe9bjOR9H8VI/SJUfEpfLfYUCH4WnTYS5cFJMZq0z0MDB9yFwlFkSPm7bT5hE
	 IRiJBQSE3yxb3X4Das/cFfgxmDM/hz7qdSMEfHFgdkbyoRB/kY6EFu7Ga8sUGiQEAizs9
	 Lpj1eliqYecmNtZXQSdwmZ3YTrCaXjZQyBavWihntyYPbrKPcsF/n3SZNouiw5c+uZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZgygkWbR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D45D8606A325
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 21:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D45D8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZgygkWbR
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so1301a12.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 13:41:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796938911; cv=none;
        d=google.com; s=arc-20260327;
        b=XZabZUjyc+SL1FAskSZ8MA4810FoL5KL1M6O8LqdiyL2IMuMbXx5BLnfc6y2VCQvtp
         zJDxF3ExAWM8GSAUdhbd891A7++7BxQtbgyA/czewti2Ce+Dv8ko9y9cfPI2E9IR8O6M
         8s3Tl6+A3vLdiMq/RtTmwhzabzGYNXvjuQlpDh+3Do68C/J8m/PNyHXNP40Vzl3LWPbh
         LEdy2gDgy/k7Xb9d1Xz2pGPMmSMA0uSf5bPVPNdUcGVxNmYoFHSI+GhX5TKoPCD/Avlj
         xyHNrJujQqifh8+bDZy7Iy3AasWU3YyWZls6Eld5sArr1hLI0n6ixBRdZD3E1OEWmD5M
         oRRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zmtBkKfRMGhN6cqnV7fGB4S88XzQJL6g/EDzdaRKcUM=;
        fh=AGYzvEH7cjn7YKap+etZYx+YS++W92qzY7vYvsijp3g=;
        b=rc5JaTt2sFJ+CXUTaCYykYybA3bXTgFnM7nOwb3xBHwtlw3zy7l/oWk+yb7MDDygFO
         sP+OX/LorkB9OPqoc/u90CvozBdKCmZvR6s2FGImGGBtObjKRjTSqkTU0OMbrl1r4PLi
         n2W21i8j3XHd43DBtxfau4I1iJJYGP5SMudlZwD7xKmZNSFa8XiYk1bMKa8fHMKZoOaS
         2xMHiYLSq5pwCW15SKFe0UckCm3j1VpqP8W/nRO07L3kEZaTp2xUKR8nle45buTYuaH/
         opgN86WSAoLzOMCfWk3ub6ApJ6xdAuqRpooBI+iCaNvGj4Pds9YYba/2dY0ZKd+E5Fjy
         s3FA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796938911; x=1797543711; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zmtBkKfRMGhN6cqnV7fGB4S88XzQJL6g/EDzdaRKcUM=;
        b=ZgygkWbRBoqcP7U7V8zook+XOB7HFJEZvrXgXD8LDhfv815n5K6OflbVrhtc0u5eUL
         13Vtn+tQEPAjP5wXPfUaweYhyPwdqDgE5C7G7QY71jZJzZGYGJM0+AJcJAQf6Rk/LKLS
         E1l2Ol5lX3e7TNZ0aO1vdOV/c3u4W0wk9hxMiC83jmy8JyvsvcxWO69B2nD8nTaQcn7P
         IB39F6AQUj7AtPBGYZdG3Qcbj9Akqu9c9fvTJcW9ILPcQtX0pktmfvD8PmpAdvLd+2f8
         9YcZ2aeLXzQ/Pto3MVR1WVPNVZgk/jjDN+mjxahPEnhEaeBZvPhzxqsaaL81aJ9vGHeD
         AYpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938911; x=1797543711;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zmtBkKfRMGhN6cqnV7fGB4S88XzQJL6g/EDzdaRKcUM=;
        b=aHvoVMDKMtJ2HYdwTaDEkrfkigeFJRyih3cMv8tsCL2OupFvl/+eeOjFRIhlNxCP+y
         aeLZis8Ynk8gP2u87G/KwY8CwMjHx8H5UUg8xdyL2OitZmmx3ZUgp1ws7Zkm/bZeMAjm
         E1EWv/2vNu+tVBSFbD7OIkeH7xeAjRyT8OGlS4JmyL3Z9AMEKKMkc/cYWawc930yjxuS
         OMc7WVjnmTjyVggWIcc5b+GtdfHKfM+BR9WxNUaqPEhEqlcukqLMslAi54xP95IVK2xx
         JsOj9FNXtNnB2rUP+aSfAyVaQoB0vKrjWnhANif3Z/Gr7SnGCDm4SM69Wb/hs0/+gn+C
         0knQ==
X-Forwarded-Encrypted: i=1; AL+hErHjfOBNCGtVL2/liYDbfKYMuAXiFQXHi7kgf1hU/LZocROnzqj2K81B36s+TXwLAnHnQ6CMOIQ6hzzFBewnho0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEU6eleUs2msfALsqyCD1A5y+P8G5ZngpTOKYJayZsVEoQe8RQ8
	iVamJclSgw7fCWkcXw2p3WJmn7wO6i5oYb0BuFJOsce9fsh7wFNMRU+ocVd6saOIUcu5Tt+Xq3s
	1Dfrnv0iCxiLEvXUjQKVRWOlM2lI6jkcirfdwxRnf
X-Gm-Gg: AZFdTZfSJpXR4PbbWrwbKqrhCSgAscLVCV4BryZxnZjVy3yr21j8ekXyOWpZ8SUlCtG
	8ger3cmlPtFqCSLZGG2TgEUt24kHrCm6YxCMTIQ+OXsft7mkdixToRrhe+tulukWAY7OifKAq1+
	cvGGYelTYcUCAfHnxlg/hFLhwrK0cnmuYMXQfx+vygQ21QmsYMnFAiax0AvtdTuopxPRJxGiNVT
	eQiwNT65gICFmAjWV9WfcTsmxo0XbWCoZt1ZEzlgNJkSaOqhb70XhJLZvKzQD/ki7RNQNkG5RR4
	AHMcKije++kvsKxUQDKzfTHy1Cl4IA2m9TBUUshMYuaH+WyeiJTUW5DVtQl1Q5j3T/p3LhmtauV
	MPL4YYFlf1ne9aYOY9Slx75DQbzvmCsl2r6VcPVr1lvMrKp2dQQtK6yRl9Ws5Vh53liT82PPTEC
	LoGVbHCBXTFrDD9Mbr0FYFkCfD0FzDAf/jd+9S3eAfykOM6cfPKDY0uGC2WYfKnq/Ux/Ifdg==
X-Received: by 2002:a05:6402:2387:b0:6a6:7385:3eac with SMTP id
 4fb4d7f45d1cf-6c17baaf704mr11391a12.11.1796938910576; Thu, 10 Dec 2026
 13:41:50 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204231030.3815575-1-almasrymina@google.com>
 <20261204231030.3815575-4-almasrymina@google.com> <db7a3eec-eba4-4d51-9eb9-94433a27bc2e@nvidia.com>
In-Reply-To: <db7a3eec-eba4-4d51-9eb9-94433a27bc2e@nvidia.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 13:41:39 -0800
X-Gm-Features: Aa3M54oabIsS9GgUQbXah7XcrdKCt-EBjBMzuDe0GxjRSInyhG95DeJOrdZgDoc
Message-ID: <CAHS8izNkQVLAY5rvYJogdZJr=8sx5xC-69Br7ad09TVS-JT6iQ@mail.gmail.com>
Subject: Re: [PATCH net-next v5 3/6] net: devmem: resolve leased RX queues to
 physical device on bind
To: Dragos Tatulea <dtatulea@nvidia.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, David Wei <dw@davidwei.uk>, 
	Pavel Begunkov <asml.silence@gmail.com>, Jens Axboe <axboe@kernel.dk>, 
	Weiming Shi <bestswngs@gmail.com>, io-uring@vger.kernel.org, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 11:38 AM Dragos Tatulea <dtatulea@nvidia.com> wrote:
>
> Could this patch be split in smaller parts?

Sorry I don't see how to do it. Most of the patch is adding the 1
helper and integrating it. I don't see how to split the helper and/or
not hit the -Wunused-function warning. Do you have a concrete
suggestion?

But I can slim down the diff here per your comments below.

> > +                   net_devmem_dmabuf_binding_unmap(binding);
> > +                   WRITE_ONCE(binding->dev, NULL);
> > +           }
> >     }
> This is a big diff. If you'd use if (!READ_ONCE(...)) goto out it would slim things down.

Good call, will switch to `if (!READ_ONCE(binding->dev)) goto out;` in v6.

> > +           *phys_bitmap_out = rxq_bitmap;
> > +           return 0;
> > +   }
> > +
> Could this loop be folded in the code below? It would yield simpler
> code. Also in the caller (no need for a check when freeing phys_bitmap).

Folding the two loops is awkward because the non-leasee and leasee
paths check opposite conditions on rxq->lease (non-leasee rejects any
leased-out queue and returns without locking or allocating; leasee
requires every queue to be leased to the same phys_dev, then acquires
netdev_lock_if_alive(phys_dev) and builds the physical bitmap.
