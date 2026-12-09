Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796832679;
	b=dw/z0I5iDDeweOxsrzSq/3sSPHHWlog8Z7O+Ji+3nGITSvyKjlnG4xYQS4ZHsX2Ap78X
	 Z0atgueX/DTFziavRvlSqMjGcoj8d90PeEpHvQb9kCtDJ1OhuYEA/XzNkVQUsT0n+lHN/
	 5k01CQLN7rFNPpDtrcxWd8Cny4Z32/Ai+AvShzveJQgHVBedxNIPuKuE+JmY32DMgLEJs
	 9JDOCCA+y76uPhkgeF3AuOOuMU/pOTg9Jzs7TBcV+9zaA/SrCJg0Rvc1yO4HknsxzPps1
	 MP+06aGaW/kleC5ZUjlGtlVeTmdblcTfjdDLov0+YVHFaWQK7CskGScqShC0QXLpDbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ulZ6x2BHO/Oe21oEPBznhJDnGfWkWAeIc1W2mQpfQLU=;
	b=SVlldZ80TbJVkJSyl5q3kFjCwVHuWni5i+ydu1I/1xzPJDzB/uE/y4EDsobxlPYw709S
	 sDbl7nVrj+9K3BdumEQp6q8H6b8GefX11HAqLvpC6tznz/S0P+vrH9ptI3LIzq+QDxPRW
	 NIuBQ4AQBTWr4m4PPvEOKu4Qqxa4uwhqthOxux9jomNPSc2Cy6TUIORxuzpjPwTdZwKdF
	 rb7zdo0UI/13lgRflRi0x2/W5KdgXQGX6rz8ET90Bw7sw2rw6z+WGMIDG4Qi+MLlLFBoX
	 ZKd3xEXb1wb2hS9j6VrFqtAIrozKS9XLt5SYxqpRYAygLRmLa7EcVXPvFEDyHRhpdfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=WaGc69tY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8915A606A32D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 16:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8915A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=WaGc69tY
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55d2f5f1e26so10435791cf.3
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 08:11:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796832677; cv=none;
        d=google.com; s=arc-20260327;
        b=FQgpWnd6d+Xx+Wuccxs41avnuKNckaxn6Cz5CxmlyjPJzW74mJ0LVuu/VWfEilk7dR
         PqoT283+RSIt9F2fhC4OjGJbEtdhVIKHqunkApur3ss4Id7V0z6+B6AiAI2BvG52YbOQ
         qNVJOMPj14AfzRA3As7FxbzthFQLCVh+lTIPMzXWoJHgSSb6Zf6DDD+I2wrHkhlF3Wi2
         GSZGGi9xuJaYF+YHAF773yhvVrI3qCO1koOLwcOdeI5+jhM5ISU1E3WfxiTT9RgBM652
         J/fS3jQK0MQmIkioElPfbpnp1lFRpibTL+/+6w24VCCa5oa9cZbsWP+3PCyx/y375WN6
         PNVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ulZ6x2BHO/Oe21oEPBznhJDnGfWkWAeIc1W2mQpfQLU=;
        fh=4MFOX41iLG0DZP2s3wAcO4dOI7z9NGyn7+5t2N45bjM=;
        b=R7/dvhVUBs69dDn7aX+hND1kiGJvHxXmh5OnIvDtpJHMlM7n7gcbRUiier9qmVCLPS
         uQtoNz5XKzmM6BFjYfYplbbXbS6grDqHuscDQ6eB7+Oq8GXXBJ7HqyrTHus0GIU9OBIP
         dCQn4lseurm834LkB7jzLw3swtDhjAEshFVlaJTqMDu1pQSsOEeYKbX0HPv7wjxiG4+S
         zwlXLTsyzM0ghyKzBBAe5ULMjpc7lzKUS6qzfFqB4QMBc2tOAL9+fsHfyLe+3cNkQjKS
         njd7ZWPjOrv+47anQ3zNUHUZgZncgpOGw15MGugdPuAknxWI8c0gNW9mUOTbM31kb8lw
         7IiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796832677; x=1797437477; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ulZ6x2BHO/Oe21oEPBznhJDnGfWkWAeIc1W2mQpfQLU=;
        b=WaGc69tYDEsHSC3wuoNiHw039xBn++Wf4PwxuYt1xyp3BbN4VJ+CB7D/76Zid/yrp7
         dyJFylCx9aAPhuTh5nOOjrfcpT41FkopqHmUUvHUaWk0Csys2V5v+5et5kG5NG8nfoYu
         8fCgYHD+XAb8kSxne18MGv8NYkX8sPemw54Ko=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832677; x=1797437477;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ulZ6x2BHO/Oe21oEPBznhJDnGfWkWAeIc1W2mQpfQLU=;
        b=PGCrjcC+X3qJEK3rUMS1AVq2MsrYKOOS2Yy0tZVen0ta8Q3/7r+YCiR30TNZm5qsm2
         d6eChJBgG86kKM1ehSCFlbfxLAuiZRq/W6sERTXarLuuKavCoIc2wo165MuGmspvWmLR
         ic9OSDgO/ocP9u426fTzUx2gq9AhgxkhOG2ELwMcIkJvg0DsH5ihIjfTVO37O6vSGHgg
         gTPYLBga2tj9BKDax2c4Y+BGXOsgfmUay/sgbze944FLAOz8dfrqSZb9JAO8Ia7l7heq
         B+fQCCWIbQ+sF2FbP44+wj81ny52wvNWSgLHVL/IQkLkcR7Vj7UEc3Ao42DoPeG6BuAd
         WlHw==
X-Forwarded-Encrypted: i=1; AL+hErEccEmPd8dYuUFNioNV7FvNxp0q48Z49oT3sdSawyCc+K5zHNOAL6S4bxoZh+x48hhCQLCIPUog8IxVoEQUW0I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ncBE/nv07ErNwqIvKQp5qvbF/cT3ABUfPbezjQ0YmWhQD6emZ
	PeW6/gzqLXt7N7QufDAnu7XcT7tpRI/5I8Ap/3xgWvUcvQlCUdE8BcJwIFSBxxAAb6Mn5E5/tl6
	nrgSMvyYUxwQyiIc9wyYUv4MUaEHIqUCbKKKQNag2Lw==
X-Gm-Gg: AZFdTZcPG5LlBrspO5LVlo1eZyvI92XjnqaDH0Oz5O2OvZAEMM9QIr10DdJsS2OBIr8
	eqBvi3odc73Nkv95v8UK4s+9YVQHOdxgUjIyYmzi3n6fvZrhbg8RftG89VAa+vw1R2vNEjGxR56
	haHR9OfN031yecNvNHfZUnAsaNgsDSvDcu6+vlPMjvqJu6wjtbSBERETK2rS0cKNPT8f5Kl4sbP
	ChNrtHOF45wnpQowewgNY2fb6aauOuu3yPNXzoMTiKUxVEkEsAJC/YANSdeeD50AgN+99K84I6p
	MiHdgmCh1AupW9RC+5SnKSbfE4JkjjVnRyNkmfMdg+BdRguMbaz6nAKn6gLAdJ19lTc7el5/rh6
	zFJgmNLu17iMMpLhj9MHGftOVtQyJVZVmjhxVIpauP96M79NLwKRZTGOEezBh4zYNm7ZJB9S+w2
	ipiSYIZgbJ6UbQZiMyIA==
X-Received: by 2002:a05:622a:164b:b0:55c:d707:5994 with SMTP id
 d75a77b69052e-55e7da5a083mr51447821cf.32.1796832677364; Wed, 09 Dec 2026
 08:11:17 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121001608.996811-1-jamz@amazon.com> <20261209140718.726721-1-jamz@amazon.com>
In-Reply-To: <20261209140718.726721-1-jamz@amazon.com>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Wed, 9 Dec 2026 17:11:05 +0100
X-Gm-Features: Aa3M54ofIqf-Eal_afIvigw_sssHbpBK4dumn6zrHKk5BbsP496HKpGaluE2cWA
Message-ID: <CAJfpegs3VUTFMsARxOWCpoD2+RZjL9=SNerKnLCCkPBod5D9-g@mail.gmail.com>
Subject: Re: [PATCH v9 0/3] fuse: atomic open
To: Jimmy Zuber <jamz@amazon.com>
Cc: fuse-devel@lists.linux.dev, linux-kselftest@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, Bernd Schubert <bernd@bsbernd.com>, Jim Harris <jiharris@nvidia.com>, 
	Horst Birthelmer <horst@birthelmer.de>, Luis Henriques <luis@igalia.com>, NeilBrown <neil@brown.name>, 
	Joanne Koong <joannelkoong@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 at 15:07, Jimmy Zuber <jamz@amazon.com> wrote:
>
> Hi Miklos,
>
> Bernd has reviewed all three patches. Would you like me to post a
> rebased v10 with his feedback folded in? Let me know if there's anything
> I can do.

Will get to it.  Sorry for the delay.

Thanks,
Miklos
