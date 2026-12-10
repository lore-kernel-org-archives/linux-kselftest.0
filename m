Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913636;
	b=BNmp1UQ4nChbGEQmr+fFGAtVwJSgHcsL/I2n0LPaRtNcRBcADWPcmdwY2QSzs2IrO2Vk
	 nAdBr7ELAF+SUIpc2gy1HFveA67MKyqSZXpZ0RFbSdnCQuPIZoJ9wvgWFBhjBS2Ys0IGc
	 /vW4Q7+Vul3M8zfAtJm8DGJqDITBZaE0kqCkPz+pDdQ6yw59M6flMNG08Ny+XltURm4Jg
	 DQ9QEoBtFnp+WevnyG/tOJmxmFa8I0wf8gDYlZOILG5poIiu6Z23L5LevRKQYGeLxMrnM
	 Cwngtev6PKeNkigMIya5/sIajomm248f+bPpWPVETbYmOlA/fFpTF/kp1QwQV2p4nCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=WdYmV86RtkpgE42wiUAeqL9xz0wWqQ0/SWbeWBCPZgQ=;
	b=wPiT8cC4rPUJzFfvUrOXbyHAdWj0ZVPOMfI8FuPnEW/YiiGmByqS6Lzwko7PnmuYGCc+
	 SIF4GAHbMdLh8aoPhfd2USMV7Bpy/2pBIkGn2n/HiXnenHXkCIwsdLLS69cKquFAVrP4c
	 mdPaJt8RZm/ov1dnQiDWKO+z4UwIZ3NbxxE9ICYECHsVRMb0M5hWnfEVDRQw7n5KZUzuO
	 71Dh/FE7XPQPuVZU/3HgxT/D49BzLuE3U6mKoj2E+Eyf+vnjCRVqKIOIbxAhqmwG2YsGT
	 XI0U5j8yUXRWcmfsKeE0gzgIwnMP319FDo+MLUcN1ICpltesQ6DEXm5tONVvlfeFXkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VS8iq2Fg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B12F606A329
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 14:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B12F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VS8iq2Fg
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so2942551a12.0
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 06:40:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796913635; cv=none;
        d=google.com; s=arc-20260327;
        b=dltxlJsLTIhvpAJ9PJ+4RFJKrDR8juPD9lWcTZoJlnKm2GJyZCVkRPZaOMqIRlTKOd
         xSFEHR99lf+eLpjVyQzTNz5Yuk7AbPB6YPxCDbULposJ1iJozzicIGsGtjdNCgz2hYvC
         OCvLpmaoDH7unIirpOkOQ3YgPYeBx60TRDy74YN93X7/f/NmMeZveENU13QexIgOLhux
         IHNWhzj2MjzGbXWnXHzdJmZpxulvSGxVAMrmaE6pKOEMwGG1sUWrfJ+2KfiZE2UD/yu5
         +bHUKenXXncKeX8tBSy5lkfPF5aGXdBGyV9nfByn97vthez+3+z5sF/HiX4MxDR0BL6S
         zi+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WdYmV86RtkpgE42wiUAeqL9xz0wWqQ0/SWbeWBCPZgQ=;
        fh=3CPLz7nDBAtHJt/a4TCdymroHGsmmHe+ni2O+oxkevk=;
        b=hjfTQRJp00/bx+/BPWMdayRLIK894ZAMizKC1VD1k1hTPsvL6IRaT9xd1WlKjHFzwo
         mfzhCaZjFtCAvr/KsrJh4Xh36TyOyLL/M+E022qJatP87AVNiaT40gKlsfktXqbFnpZh
         rv8K4cLPFXP9o5Vj/8syfUzHg45BX8fTvYmRq6ye+bpkyKyl8bEcbDAK9/jyMX8SF1aV
         7VaBPYGhDU3viuHzSGe58fhOGc1hUzjdyZaiNt9k3tJUUE+db4ZtybvQHXbsq88hPfrb
         dhToxAitD7BnuFJ7Hl44KRhDEo7zgpMXmqjAqC9jvCBJ67LwdSobEE7V/P7AC2M1Y9JS
         s8DQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913635; x=1797518435; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WdYmV86RtkpgE42wiUAeqL9xz0wWqQ0/SWbeWBCPZgQ=;
        b=VS8iq2FgCa/f+H3h0pIwNejKG9KJfc3EbQ1oEO2qouilxWjwroU57lbETqJ9QyORqk
         pKwiGJan/XsdFRKO85MflGcornjp4RgThjZ7xeo0R7paZ/UT6vGDCKjiLNUCPr4AjNi+
         fGCvbDxU0KrzVfmxuKMdCGM7upOIcZM6qRY4WYUwQgGHxmJwMImKSourdzF5we+DJgqV
         0J/UdsYExZKzO2mJwUXReAjVcacyjw8tHNo1IU4NDIZgHJqRESlViNrJf3I4Sn4hfkdi
         vNIbBWxYukpFwcMbg4guvI7UNIX+B0JqkDqXEMlfbvPJUVinWLuUjMVBPW1Plolr6e26
         YgzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913635; x=1797518435;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WdYmV86RtkpgE42wiUAeqL9xz0wWqQ0/SWbeWBCPZgQ=;
        b=g4IMrqzS3wooBzsOauRQNpWUtJIkoHoA+IUxJM2tk4GmhlJbRFUdM7uoEmhV+trznV
         djvUISpnVkH1/SZeUNHRFXsRgBVSkMAHZyHlc4mw6CRXtL4gANk5iPQYY1hf+ID7O9uf
         z176IOrZTRkF3Bb8gvlusOsrIgiTJq22zXRbPnCIUTPm4AVi+NUYKFRO0eyvPR2o07E2
         hyn54mGsyB0BYK6AuHXzeG8InwKohqihPDEZ/OlBJltmKPMCqz1OZcIhuM0+19mdJfGM
         wBvn1+yQebEhzKwJJxM/pT+FhwgMewReZgP6q67vsytfUM6b2zdpHITZi/8mTsrbm7Lz
         e16w==
X-Forwarded-Encrypted: i=1; AL+hErHXKAguD6KUIsXLFKxoU7urctOxVqmp60ZopowNoOkFS8hb14oukf56vE1KNQ1IDU46kgY04zLFpZcZUqMiRms=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLBlfGD4bnKjcYdjdz50/et4dTSUnLW+tXMkcGX0Dt0XjQqFU6
	A7+OZncA9HdotmHgYMc7Qj91qk9ymCWwVE/Aqh1z9yG80aRhfb+JOL7inIm6hq9WLoLblbMMX+7
	154m279UjSZhlY7uhk+2ldwJ46fMxhrw=
X-Gm-Gg: AZFdTZd37q0ZDu4EB6DhMobWAiumEoCGzGq+Sg50NMms9Hv/AJPZmYwcivpm+c+bdjj
	6FVqCjO9eGgJuNI53gCXCUtp/7rost6LtdUdvyWW8+BY4CUxmYUpdcds34QRMdL7h+rRNXoAlKC
	dNGfjNAD5d/YRBKf2TYZL9vbGSro5W3520OD4F8j28g9s466P3uRIXpI0TcBlCyb0g71YStk4/r
	cT38cTh+u3r6HQxM4KoMgfhLqUUZAqrAVqSo1aOjq0+LvlqckJ8yeVg6JUG5I0dq1GW0hDhwMVF
	nEU9DNUjgNOKKyBPR3tmQN18oQJrUm4FbUj8XeGwk/KoB/XYxfPADqPNNODMuaXIBtIMW+ZpkMb
	ERntV76BjaX3VAfILiMWDghsQTQukUY1abl8=
X-Received: by 2002:a05:6402:13cd:b0:6bc:3179:8ed4 with SMTP id
 4fb4d7f45d1cf-6be65df9eaemr3857570a12.17.1796913634551; Thu, 10 Dec 2026
 06:40:34 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260909073136.12863-2-akiyano@amazon.com> <178902908512.219967.2016362197342682155@kernel.org>
In-Reply-To: <178902908512.219967.2016362197342682155@kernel.org>
From: saeed bishara <saeed.bishara.os@gmail.com>
Date: Thu, 10 Dec 2026 16:40:23 +0200
X-Gm-Features: Aa3M54pntG-5ABZoq01mB_i5O5zg2fHZvCojZQcVD8GGlYef5FMqXza88MQM_ZU
Message-ID: <CAHfVqdUTM91HKNgVPXbMR9SQ=4wUGTT+YdW9X-xJE_2_gXkk6A@mail.gmail.com>
Subject: Re: [PATCH v7 net-next 1/7] ptp: Add ioctls for PHC timestamps with
 quality attributes
To: netdev-bot+sashiko@kernel.org
Cc: akiyano@amazon.com, davem@davemloft.net, kuba@kernel.org, 
	richardcochran@gmail.com, netdev@vger.kernel.org, edumazet@google.com, 
	pabeni@redhat.com, dwmw2@infradead.org, tglx@linutronix.de, 
	mlichvar@redhat.com, maciek@machnikowski.net, andrew+netdev@lunn.ch, 
	andrew@lunn.ch, cjubran@nvidia.com, guwen@linux.alibaba.com, 
	xuanzhuo@linux.alibaba.com, dwmw@amazon.com, ysarna@amazon.com, 
	zorik@amazon.com, matua@amazon.com, saeedb@amazon.com, msw@amazon.com, 
	aliguori@amazon.com, nafea@amazon.com, evgenys@amazon.com, netanel@amazon.com, 
	alisaidi@amazon.com, benh@amazon.com, ndagan@amazon.com, darinzon@amazon.com, 
	evostrov@amazon.com, ofirt@amazon.com, amitbern@amazon.com, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, shuah@kernel.org, 
	corbet@lwn.net, skhan@linuxfoundation.org, horms@kernel.org, 
	bhelgaas@google.com, vadim.fedorenko@linux.dev, dwmw@amazon.co.uk
Content-Type: text/plain; charset="UTF-8"

> > +     ts = ktime_to_timespec64(xtstamp.device);
> > +     tstamp->systime.sys_time = ktime_to_ns(xtstamp.sys_systime);
> > +     tstamp->systime.sys_rawtime = ktime_to_ns(xtstamp.sys_monoraw);
> > +     ptp_fill_sys_counter(&tstamp->systime, xtstamp.sys_counter.cycles,
> > +                          xtstamp.sys_counter.cs_id);
>
> [Severity: Medium]
>
> Should this path also look at xtstamp.sys_counter.use_nsecs? cycles is
> only a cycle count when use_nsecs is false, and the timekeeping core skips
> the conversion when the ids match:
>
> kernel/time/timekeeping.c:convert_base_to_cs() {
>         ...
>         /* The timestamp was taken from the time keeper clock source */
>         if (cs->id == scv->cs_id)
>                 return true;
>         ...
> }
>
> mlx5 and idpf both report a nanosecond value with the timekeeper's id:
>
>         *sys_counterval = (struct system_counterval_t) {
>                         .cycles = host,
>                         .cs_id = IS_ENABLED(CONFIG_X86) ? CSID_X86_ART :
>                                                           CSID_ARM_ARCH_COUNTER,
>                         .use_nsecs = true,
>         };
>
convert_base_to_cs() doesn't clear the use_nsecs, that made sashiko
wrongly claim "cycles is only a cycle count when user_nsecs is fasle"
btw, shouldn't convert_base_to_cs() set use_nsesc to false after
conversion to system cycles?

-saeed
