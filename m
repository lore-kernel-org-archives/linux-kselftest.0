Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278429;
	b=ev9cIB/FwI3LvDffRRCdkQGVgEw7hEz5l1RLXJc7Ifa50UdMiWuHbUkpK6zZjd7wknPK
	 8rd1ETwllIZ07jsm+9EmDcYWnnj0pRJ1GYcb5gX/C1pVViWszWtx0Oxj82bq4qLGu4rHg
	 y7cMkQv33+LMyv9R1+4htHRw13mO7GcRqMERcVE+93CjXe4BohfNtSOXFPernyIJZguAM
	 Qf5P9GSDbRSW2QmS39IX1jGtHHAHOZkZzhZEjymuSnLy3GeLXy/ye/U8SmoXd23qWnkLH
	 sv+IxBAjc+arUXXpuexL1p0Qf83s94bIVqpcLnyIAFhG6fmFIFGGrqjKuhuArg+NZaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ClHf3GEjMKxOZurlBurxTgv5/2iwx0wFHIdkOXDSHro=;
	b=whhMjpL7epaKo1lxfHXzltehhrChzzWRCaztPzKW61AfvPPzhdKE1L7MMMFZTw2vkV4b
	 TiHR1P9nB9iopxwSwo52me/YpWuSQEsMpQC/4OnvC1C4+Gwgjgaqrzu3lEyLqS/+Xvcqh
	 nzNgot+lM7UKspPlwJBRfL+ESzr6HMDG3txZ8xnm23JKCiaguTLRCmaGD6HWMCHJLgOaS
	 y79gi4CQdNPGH2KWteUt+XBKhlST77368filPFj7W0MZGkSGsSohLbDnc8oMcOwagAT7D
	 P8FOc3ErDgr9M+nl5bW4XCdN0P91qgggYG+/Fubkg29MS8Zdb13uWlD4sKA48C5c7mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yiYTNdZQ;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57283606A31A
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 09:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57283606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yiYTNdZQ
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c525b413cceso658694866b.1
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 01:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278428; x=1798883228; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ClHf3GEjMKxOZurlBurxTgv5/2iwx0wFHIdkOXDSHro=;
        b=yiYTNdZQg2TnCu4aShqvOgFLSQXaJXAGZlSOIPupxZMO76QTWHe0KRBw2DwTSYJHXk
         P0FWHxtFcMaavl+VdEgX9jqe80nOwutFd9bceFwXj+g/MHLHtPZ4MVughw4ZYPcRR7Bw
         epHMhDbLgB9P3EFbTNYK/FyPvLPy2OqsvsOh737+K/6gu/FOdoSdJ0tKBfboQEZgptp9
         fwVsXQEBXNPkKFS0FGs0wqElZ5l3uK5wdU8M1snz+a9+DmiAswlmbh3PNfoB0Pgt4j5g
         RydD0TfkSQV6cq0qmM+TbeQ0tMrfKFFYZZEQiFxRUIsb03NULQJHF2e3xIzpDjrebR09
         UI6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278428; x=1798883228;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ClHf3GEjMKxOZurlBurxTgv5/2iwx0wFHIdkOXDSHro=;
        b=XfAkslmhM05FM/BNQLtXKjT5Fr8EP6t+BPtFLQEtSxDRYo1Vxm/YeF49j5uMzI7tlY
         wSpTZlANZuVSzi6MgrIoQeWdXAYUC/Yzyi7aimi/AniibphMj3lI8dFsGSR/LB825hrP
         DmkwCRgIe470z51dhvfdZKZhyEsA9AfUVbeyxrJR+r2AJCB5+SucBUYQtFwKPHK09x4g
         NmuE6L49U8CddpScphPsy+NICatbNpngaoauKQUT/1+povhGHCAQszSbMx3dm2rV5bPJ
         dwO0pg+Nx91zA/tkEEi0exkbmViTFlzKAuPvWdh8pVtpmGxrIrXBtDyq2Vr9L93W3dRG
         BhBg==
X-Gm-Message-State: AB4q+uG3AS2WhBrimSnfa0tQZ2glujCdzEykpFpTRSwmra5ilW0P+bhF
	XicHotGtkTlZgY975dPJ4VFBTTC8osxPPDy/WjAevPqkzhgf649dG9SL
X-Gm-Gg: AZFdTZdwDF9xREk8gsOjuZjaQQLEIhAVL46sRl8V4JS831LQ39OlxUBCOOPBkkonC0R
	cs7LvG8QAICbz7HO6G5GfJLsQ92WDWMGx8MeNTcYiomDtNeaOe0IQdPBtslz2UoTfzzCCSz3cLe
	za5dwDBeS0zNrZCERWccBi8xSbz/d7KVHcaAAHK+MXrIk+dPO2+5vHJSAU/6TzxLqhqL5Zm3IUa
	vyo//NjFdm1VwKcW+rChHQEk8gpewzptn5e3CqlyqQfzqLIEDX6mK9ED1AL9UftlVy8pdxOI8pb
	0vla1qAVqP0f0xVpdB7rJ+xm7D6XO78fJTSMIU9922oeigwMmkDSmiHLmL6oeoN/0KGqeHs07B0
	oFR6Tq2GS1b5rU8mc+vqYgxRUUMSrqfhR3WqtLOux6l4/B5NPRs+sFwjjdZYXVXYq6FTKPU8WZr
	eoYTbk+/eVEc2Fh9gJ1OEDzl9iY8SnYpaJenWfLeOECb0lT+06T9sIYgZ+MHy68Gdhl6sIxj8ZL
	zXDM4uGpVeUmqp2lz+5WjwCmMKuHGCcPrEpXYM+Tqq8ytLDeLlh5HfjW9cfYrV1Wt6Xv6u0j0Gf
	+v/A5TNmo6pFEwcCOJ3nEB+ChCuXtplnfdZBe2pnTrfuVbDzzVt1mz7lGDNNrwfsKkFpomacy2d
	dGoLqoRjA11CX8gTwiaK3LAbyCtlxCGDbORJ9E1k33OBXiDRicfDn4yg=
X-Received: by 2002:a17:907:9281:b0:c55:677c:aa17 with SMTP id a640c23a62f3a-c59ea80ccddmr837094266b.32.1798278427467;
        Sat, 26 Dec 2026 01:47:07 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c59d2ab1ae7sm452513966b.56.2026.12.26.01.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:47:07 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Qijun Xie <xqjun0315@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-unionfs@vger.kernel.org, shuah@kernel.org, miklos@szeredi.hu, josef@bacik.io
Subject: Re: [PATCH] selftests/ovl: test readdir on an idmapped overlay
Date: Sat, 26 Dec 2026 10:44:05 +0100
Message-ID: <c98a3ac15677425791e0c4aede6cc4e0@gmail.com>
In-Reply-To: <20261226052352.212691-1-xqjun0315@gmail.com>
References: <20261226052352.212691-1-xqjun0315@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 26, 2026 at 6:23 AM Qijun Xie <xqjun0315@gmail.com> wrote:
>
> Reading a directory does not require search permission.  On an
> idmapped overlay, however, readdir could silently omit a copied-up
> file from a merged directory.  The internal lookup to get the inode
> number checked search permission using the reader's mount idmap and
> failed when the directory owner was unmapped.
>
> Copy up a file before applying the idmap, then check that readdir
> lists it even though the reader cannot search the directory.
>
> Made with an AI coding assistant, reviewed by the submitter.
>
> Link: https://lore.kernel.org/r/20261217-b4-ovl-fixes-v1-3-96b0ddbee4fc@bacik.io
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

Applied.

Thanks,
Amir.
