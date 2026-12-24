Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798150000;
	b=h+tOEi/CQ89WrMQH7gMhFyAgbCAulpK7dLaHO/eSLfA8KIklWXiYEd+xj1InrzdkOZDv
	 OeEtbzzMoQD0MikW5RivW1XZmNCzIr1pz/WYQkOubT13EMXZaa76smFdYVl2NiUhS83A4
	 Dm1TrfsU4yZKP8AQwYnua5GEpN23GS2mxlXGMHhO4fdUCnuGnIxZpOohBywu+1jY7mgdo
	 mhENGaH7vuckb42ybZ4a84MWtV5eawZe08x+3OkkK2TZyCriKKmdNzvH0t2uoCQprityF
	 EWKxNcqu/9WQEGaLUmFf8ztY+HO9xYsKFX1ob4pAZ6Jg2Pn1vF5I8YMqzNTFGea7n0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798150000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=wAuqqzyLvork+oXEMoLo0bydXUJIGFvi7vydiwNXfYY=;
	b=uKWJWij4vkWNtncF50TjXOd6UcyeOyYTS535J4eDH4RkNW4s4SpyALGRm5OAhuUZ1zUy
	 iibrWQ1alLNAwnvY9sjMzDXDsAsFHoayeoxYE5oX340ZKOGSN6X7lYo7nJVqIIKxyPIMS
	 FOw9J8Q7nhL/vdHuVm0+sG8+gQIy5TNalfXPjPIaXHSFmhptoaQAYy0OFbyYp5HZVoqLo
	 RPcqys2Ab7TJIIqrEltD/45GcXzoQadAbVk8RyqhWl6yvP061cDYqiWA1AIOgGEqzosO9
	 SPYpFwUUllKfsTdWwcetJSdKgwRlhm41sbczNJSPT+GjgJfeQD5MNIR+TuVZjpCiBQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=VPcf8LIf;
	arc=fail smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D0A606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 22:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0D0A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=VPcf8LIf
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b7d25a7276so25626697b3.3
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 14:06:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798149999; cv=none;
        d=google.com; s=arc-20260327;
        b=bT5YV7DxuZTAUj0cA6RPNpzmR772SL/EHlNC6m0GZ6DtfSGL1tGw3IE8c2IX080Cox
         s37M4NnCRcMTrZzQ5Hk3KkiDR1O8s5IsL60/7flnSHi+5/knsUpdriPjf8nNRuRL4dQT
         4mXPjbhOZTDkS6oduSY/vtRLHmZe8U8ejcydRMrEkbSNv+UPNuOXM7aKYgNMq1hP9t/g
         NCqLCSModRcv5QO8JlrXqKcKKSDr/65U0fz16CANrOQi0E+tkK2yuU0l0PeExDQ2++GB
         iomPT7zHyppgOd/ZDjSkN03/qbUt8PDxYol/kBADQvjDtrBr0KtVJGJ4wVVOpOw+3N0N
         brXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=wAuqqzyLvork+oXEMoLo0bydXUJIGFvi7vydiwNXfYY=;
        fh=hphJL1wrNHCE6rZZoW6AUjxbY6pBnRzecl5McNacrX8=;
        b=Abq8HXsVD2nKMwJOlIrbVPyJ2pHTLOGfLzsuhcdPyIv9zdnLhM644xhPwA3tN8aVYR
         1lj36eN+JRXHcl+kDQTH/0Z/RfMAB362qCxoVkEUGOOJIIs6gWv18SRNXkMVJAMKFd5X
         CALOz1qBu7pCIdV9wv/x7LGykcZQOT2tVYsz3tBW8zGhFSh8pTOZOtah/mqQW8ruAly+
         /7s/XYfsUVEktOHNI6XHypaYidm5vgvjndz8kwNPq8K7TY6gwP/VQcZhP3qKXDl+YC4Z
         B19uP9m0qqu8IEQ/mxAsIm58yEGHqPBWDmRGeHcaj4OPuAAdpdKTtPI0b3UFycF05SAa
         JeJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1798149999; x=1798754799; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wAuqqzyLvork+oXEMoLo0bydXUJIGFvi7vydiwNXfYY=;
        b=VPcf8LIforJiiJzAg47rxNeI8UWFFa+/T/PqYfhBVifWrU7TCt4E/6mFpw5X+/MENK
         3HmnfAPd4aAAF/uz4TBvAwGe53tx4eBM8r8MN7czZyDVg/PzkBu0BLoV8xgHNeyC5rlK
         dMaHKEgHUnHjn3QuBDJUJEQcJMBNrsVD9oOes=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798149999; x=1798754799;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wAuqqzyLvork+oXEMoLo0bydXUJIGFvi7vydiwNXfYY=;
        b=gKJfRnSorofBWn2LsnmKbzeVaSB/oIbfeZeKmMY7vtH7RGQkU7Z2u0eTDe0MlRrMIn
         ztQ9eCTCHHHGkGLItcd8UEy3ORF0GOxOGqi56teoc/W5TCQDQgtX1/9vsTXD1pxTyIky
         7hebYA4KTeRi4tjtTvqopk1sq52NmUPKH296WBkXhn46uwHjn7fBhofR8ohHwnMtQueh
         ec6Uw/3sQZPYOHbLb/1XWjmp6IPiKH/qIMMVKbhEqs77yHuRVnj2LnoJDkkxrnDvscWv
         lKa8/Jyz0/2PMDl01bN4qPCUHx4M35hD4f6WkW8XKcicE/rMiM2dHwE+OSrmuNTYQ1I0
         cSHA==
X-Forwarded-Encrypted: i=1; AL+hErH3S9tuKRNl7P+kTr0AObyEgOXTslvvhgT8r2iHybb1BAT3XpMG65elIdkrm/JUggq+B2ISJlmscx7+zs+t9qA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSjOcuoAQIPcAFb9m+LC/bPipaQ59HjHx/F1SB2c3KVK6PTLps
	LGYtTXlUeTRMCUTCa4bJ9UJYLqNCYy/xTDsSCej10bfTJFIFwOQXtL33EhKWXqT569BWj6zOW5Z
	it7gDfhBznz/goGExQfoG0Svir9PDKmt9PdTc4pcVCw==
X-Gm-Gg: AZFdTZfbfR+1Gdzvvyi7pPUVQa49JG2cMWH5gCVTyhYQV6nBxoLS+Ch6ovQ1i8SxSWy
	l/0uFwf27jeT1ykdXzF+dwxRbL8pUhnRjhmiuhXhLHpE5V/TlGGU0ByO4APwzRn8/eDGCqgnPs2
	Cqge26UM1xxY5cmDR+vYga30Wk1N+mPKx68YkTs6xiyRRkmiPzJsZTCqAX9YaB+2oTGusNbjDsv
	9nzLWKnyp1eR2zwDKHEdQDOLUvbQsjrnCMt6Rq9qxrpltwuOFCFBr7hpQpj7oiY6hR3WO+bGU2f
	UeyIqoaP2BtG919EXJnCIYbuZSaT7B6f2mGvwipuEP5FHTg5ghaiAACaxufPZP/4jECVaWieGw8
	Kn1gVQVSwsFjZuikrPQMiKohuB1gQlJkFq1e+rfKG3KgN6wFlVnxPQ6jMaby17Y7SPLV+EHDtKG
	f8KznIu9gjJhvTozJSHbc1DjBq9QOxRDeTMZ0XGSO/8GM7kZORTe/dQ+DoHRZzjc6PAZpxumpVy
	N5avpePLL5ZhedG/kSmSW3fYXi+pu4ve4wdixb9Tp0a1QjQk+PJebtIvEdSsqrcmca2nwbmpeg4
	htI=
X-Received: by 2002:a05:690e:1202:b0:67c:295b:a0a2 with SMTP id
 956f58d0204a3-6820ebdf884mr2603286d50.127.1798149998503; Thu, 24 Dec 2026
 14:06:38 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 24 Dec 2026 14:06:37 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 24 Dec 2026 22:06:28 +0000
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Thu, 24 Dec 2026 14:06:04 -0800
In-Reply-To: <179807827216.179043.5400848708747879315@kernel.org>
References: <20261221-tls-peek-rmem-v10-1-8536984c0308@certik.com> <179807827216.179043.5400848708747879315@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Thu, 24 Dec 2026 14:06:37 -0800
X-Gm-Features: Aa3M54qboVYIakqGeJ-dc4mKp_RtL9OxbLcLt7-0G1ubuJqjNIp_EXxFX1IPK6c
Message-ID: <CAFaZ9eq0EpQBFeX68nVXLw-Q3Tc0KAU=ZDg4avZAC8f1nx0VHg@mail.gmail.com>
Subject: Re: [PATCH net v10] tls: charge decrypted records held on rx_list to
 the socket
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org, 
	sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, ncardwell@google.com, 
	kuniyu@google.com, vakul.garg@nxp.com, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, matttbe@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 24, 2026, netdev-bot+sashiko@kernel.org wrote:
> - [High] tls: NULL deref and UAF in tls_set_rcvbuf() during
>   tls_sk_proto_close()
[...]
> - [Medium] tls: int truncation of wait_event_interruptible_timeout() in
>   tls_sw_recvmsg()

Both are right. Because of the second one, a v10 peek without
SO_RCVTIMEO never resumes after its wait. I checked these from the
source, not at runtime.

Most of the findings are in the repeat-bound wait I added in v10, so I'd
rather remove it than patch it again. v11 will keep charging the rx_list
skbs up to sk_rcvbuf, with one forced record, and drop that wait and its
SO_RCVBUF callback.

The cost is that a blocking MSG_PEEK | MSG_WAITALL which hits the limit
returns a short prefix, again and again, until the data is consumed or
SO_RCVBUF is raised. If you'd rather it kept blocking, please say so.

pw-bot: cr

Thanks,
Dickson
