Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797367308;
	b=wyRbKQ7ZVsCQejsE1HfEWa/NwaWMfPnIPlE9o9l9RnquwITO099WXGd6mJdXtP8JHPRm
	 fxRsnT4qEvJH6Jkv+lzCFuzXec3GRHf0RfgKG9DONUCKd4obpy1XUWaDZwH4XaMiCkI8Y
	 deCVXKhuecVrzeWa6AT2Hpdd6YZpGXc2+UIIQmBc4757pioo6uWECy+/UoEeI2SShbP7X
	 hPe8aIeJLdXiZ2oUur1DKv/AYXGtqyFFQyS8+EPurxBtddDr14KuxowTf4Rqrofqv+PBO
	 o62Q5HT0NkR/XAZOrHRpPAOLXoc3tXpuwgdj7S+PN095rbaI4LKy15QO7bYN7Qcn5eQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=FrNFY8FDPhw3omAqkZu7AndPeqRcYoh8MZZLmj89tZk=;
	b=dacO1o2jZ8cVnzx8XuybNdLLmy1ASll9VZ+CedepLSBjpLZSfudb9l44Hia1gER5X0vz
	 ywPGZ7ZMKw/+Gb4XZlT6Fgc/MthvxSYTUBpL2MlsXMmp+N3G/FPTXgZjs+h4FEoIyezGr
	 43wsPMsiDWMAuotWXqcidmrBxz7neKk29ezVCor6igIIwupBArC87GwW2/KRZYFXxogyX
	 KHZmarnbCo8uQxoAttSWuJPMswzEeca5X2ny6wcgqyagrJXc6JUs3N8efwEmT8JntagrI
	 spj1rvhCdKvswBVJbOKXwN44RRF1FzXJViioQlG7d0TsLn/nc8pjPOktnQJ4JeMqCfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=Fmepxcrd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC245606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 20:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC245606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=Fmepxcrd
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b335eeb340so13038657b3.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 12:41:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797367307; cv=none;
        d=google.com; s=arc-20260327;
        b=JGa1GPcNPiVUEWXexQj/Od7xEvvoxZ1+AegnLF+3jP1PnmV4MDQJ37T5gO3wbdV7wS
         ZwqgpBE8JvvEQ34mJctzMA2sTT8O3NuImzF3UpwNk+DJ7Ewaf4WiZb3dSrV6UUygjJqD
         ISzfDDoUsDEpcoioZEMewNQ4vxCIT+gRP3DlVKhfRIUhctRMI72ozbXpUyNuKmPs3v7D
         I9fBaUPNQ6LeF0BOJFj4FK2ICxRH1RPh2d/qY5bI4mME0ntb7H9eJkJZfjWFuByqNY4E
         ZbQ9U6hDcQ6Tf+XP260jlqyqP4H55Yi1T8vR11QwY9+p0scekolHuEHGzNbmwr1wnWr3
         DNZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=FrNFY8FDPhw3omAqkZu7AndPeqRcYoh8MZZLmj89tZk=;
        fh=5T6yUngoXKk5Re68hbAQv1GOqWoTu3XvO5Bo/9Gwt5o=;
        b=ptlcqTgQcEVWi1DtVzk2U14RrvMGpEd0Ozl+012GRayxUDzmrDnoFMATW/unPauJ0H
         cOhtWVeetWsUndDXNmG7SwQgjA8Wo3LT8gTk7XQHC6Yao6+9eM4JtlhGTpOYaqH68c0x
         rEoNdL3OwVv2kJuGWglVu5VwhYncCI6bADx5BOd3NqHeEv1z4/80BY3f8aI3L7d3JHrZ
         iX+AGLliU08mJBACVq8Fod8nkP7yiXp3dZAFbR53grX0+rlXdagAjUPtblp4zvTYYKT5
         acDMlt2bk17BGQGaujL1LfYsxphYaMi+8npjcd9X9qe+jFI7+aOtz106+CYjlLeuQdUe
         8M6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797367307; x=1797972107; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FrNFY8FDPhw3omAqkZu7AndPeqRcYoh8MZZLmj89tZk=;
        b=Fmepxcrdm3oGlZMKUI0CEh/DwVZdrjQCRLDf5YwGCXD2SmU4oJ6rNsCfyGUVlC45b6
         RlKA7+lLjjKWGkUJr/+JX3Ls7ZK4YTg9RqQmYy8OFl5pQ9JRmZvW8cehcA9r3BGnHjv7
         XopY42nDgtdD/j7jGw0TX3QGvo89a9Ykyzk/g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797367307; x=1797972107;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FrNFY8FDPhw3omAqkZu7AndPeqRcYoh8MZZLmj89tZk=;
        b=cGfVHaFj0XC5P48u2IIMj5kqUflRk8yRp4dx7911T96fB8v4HazpOMLxy5m1qnjfqq
         RoW8Wz6Z379jZJJfbX3jWks+nFzl07etVjnZuD+fV7TYgrx9VsSNq72gSr6FaAV1bvPN
         T3jzAwt5gxxmvwLF11S9iijf71mmsf+Z9+5pL/dxnavDFxRr2GJ7XRiL9F5h2xSj++gT
         e2LgVBwlBXH3W41cGpHZGv3DtjWm7LWxu00KuWCXb7vU3gcvIxcPOdA7Tsy1IFds0xLK
         5t1z/ejUrsMil8vyVJpnn1rAsyLnFxm2/nrG8Bw6IrYo+cFdxS68yZnf/8/xQcdOKvd4
         S5MA==
X-Forwarded-Encrypted: i=1; AL+hErFTdDpCMKGBt0luFRY9yIRkp6B8qEWM89TDGpj7sqedK50upJgCzHUHaecSx5nHuGe0vNx+2elkvtyCd8V3iDg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDAV59Pnbr392/Xunv2nFcP4ARp+RgJpeBSroEPTe8xiXjlMWC
	V/0Wo+E34ttWDnJgSk1LRCL3pOEydwZGLqD4WuIDV3ifXQuDQxzQhQ7cbD8a/rTlVeaTO9TTXvL
	vk1W0w3PFXe/1OKIddH7FjoBgtl7H2JPHj2pMS6r7lA==
X-Gm-Gg: AZFdTZevh1RW1d3cZAqS74DP6KgQ03Pbmw/lBhbWznrep1Xpu0yvarGFZnEvKRANZx3
	xr25TWrWcRTxMUB7I/tkoYX1t0Fgw9CwpzwN3TmmyRyrRJGGSl8wh0id11O/eAA4omBMuEaO6qe
	73ua3/v5RuyMeAk12hw5+QksHHxqVMvPxZG82b9sNd51S4KR+uDU3w5TpL+iEedRIi8XJKp9Y1X
	ryWEJnMyYlNZPqtl0j8NPn0/ZF1OsB3+cgVbyU4t/bj2TM3BkyHzolNpLov+xBcPRT97LZ2PJTc
	K5ZXRGAJE+R479EdH7SyqjIQNX2Dsc35jcqdih8RNt8xfi+qrLNV5uPnEe1b3XwRhEaIzp8TAQF
	Tf6ePnKLZjsSHcFnTTkwX8Ow8n6hBo+z7NF8PYNmXN+y85Vi6LcukuC7b70QqjEdSgie4iZ8Em3
	rKrYFNYpkhReYlznLMiucEzPjAeiDebYdv0qLzF9svMkgz1vtCd193mykL7Z8rCkYjoc3E4xx7N
	BN8+GKcEafVht2XDWJEQaAGPC9JtYaE7puDHiroOWe+zxv9z1PojuovlQ==
X-Received: by 2002:a05:690c:6f8b:b0:8b4:d26a:aa7f with SMTP id
 00721157ae682-8b7bb0609a6mr1077807b3.34.1797367306858; Tue, 15 Dec 2026
 12:41:46 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 12:41:46 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 12:41:31 -0800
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
 Tue, 15 Dec 2026 12:41:09 -0800
In-Reply-To: <ac44636e-ce46-4fd9-809d-24db069138df@kernel.org>
References: <20261215-tls-peek-rmem-v6-1-7fa5151a02c1@certik.com>
 <ce58ccb6-e173-4f3c-9075-808f887f061a@kernel.org> <CAFaZ9eqJ7-sCRo-xmJ2uw-At=V21RcmmnJFAp6sZxV6RKJfEig@mail.gmail.com>
 <ac44636e-ce46-4fd9-809d-24db069138df@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Tue, 15 Dec 2026 12:41:46 -0800
X-Gm-Features: Aa3M54rHOPk5Fdk2eglgF7KUrnQ7v-GcBTYWTqNGdEqsbYiLhL9Gz05RmANEo8Q
Message-ID: <CAFaZ9epVxs40Tb4b55H1ppQKJ8C7KMZTUcf6i1T+MLAVOda0ew@mail.gmail.com>
Subject: Re: [PATCH net v6] tls: charge decrypted records held on rx_list to
 the socket
To: matttbe@kernel.org
Cc: netdev@vger.kernel.org, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Kicinski <kuba@kernel.org>, Sabrina Dubroca <sd@queasysnail.net>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Vakul Garg <vakul.garg@nxp.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 19:59:39 +0100, Matthieu Baerts wrote:
> Thank you, but you are supposed to send new versions after a delay of
> minimum 24h, and ideally not before Netdev Sashiko did a review of your
> previous version, see:

Sorry about that, my mistake. I'll leave v7 as it is now and keep to
the 24h gap and wait for Sashiko before any further version.

Best,
Dickson
