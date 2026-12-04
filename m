Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423337;
	b=SfaccmUJsjeg16uRdomhJyD1zVSMjJfyVSPQ7HQVC8TWUOH3IuIgCGUgmdkrpIiOHlau
	 yBDj5GcZyoufMuP5XJYn88o001WYw2danui+3KYZIhHF2W/XJUNyEO4gusktaXg+osleA
	 LvlLmhtyvDvMEe/i5BP+e8emCwAowZQnLyRHc6lootOARbJncMo9wbn/p1rBYnAonkz21
	 m9pUkPfE6zGcDlRJw2OJwPhaNfva4KQoZZ2Jfq10PCgLTZvdM0uZFG5PwFdVNg9U1AYn2
	 VXGwWsG5LF//n6hRwrBQXPrbCMBzsQas3PV9tlkmzzA5VR6ZuntAR9lT6XqIOH6ukow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=G0G6e624kT0Mh8QTqP7RbzYyDrWt4qRG2eMA144E5Lg=;
	b=pGz/asNwf3ZVECC62l9tPHSEzMUVM8Q3moyXCxISsdkYXzqIO2JGi7Bd+jm7P9r2iLcg
	 GfzWYbXQyHUB0xHaeGu0EyE2DtZLSSIy1s+ZXJCHQG87yTzlqI1WGh/fGCoOLQzjkyE5j
	 gFwar87BNLGaagiv0rR4Y5q7k+52AqgrpLq7VrfH3vdTrWJowKgj/QlF5wf/60a9lpX4Q
	 mSfND80L0KFTb8cH2JsFkQeJY4zB/5KFn1jkNadliUEqtOC14Ili9m6ch8vWEwY87nIUm
	 b2U81zBdYGUy3DRXwNPHwgNNNrgMlEUC6nzkUXBxWdd6ujna8oXTEDMn9VUStr5emLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GfcYwwO7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C25606A336
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 22:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C25606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GfcYwwO7
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so1298a12.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 14:28:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423335; cv=none;
        d=google.com; s=arc-20260327;
        b=STDdDQJeacRvg7F+/cXlgPVPlr3+qssNXCojuGrzwRpANBkf1S4HXV9Lv4xdt4rcnj
         mP2tL19ogL+TB4Q4D/L2/c1quD1M2AyyC/CIN1IbNl1y5aD1yBBK/cVM7LAKCaxUAr9+
         Vx48cT7oh4Js0fnHdAzP+CIttOZff6/rtkvG5PIzDfkYdtUsRbIo00aGF3EU0Tx6+eZI
         Og555PrH20yt5ZHETE+JGmsQUy1UmySbxBZgZaeIlp1Yk65s0UOMpUXM0R1b/7wk+p1L
         zwF++/dQ3l5a5r3S7JF1krpKtQhQDgeJUQ/VCBXUVURj07Pkx5KqqkzQYD9lW+3HIYOd
         AKXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=G0G6e624kT0Mh8QTqP7RbzYyDrWt4qRG2eMA144E5Lg=;
        fh=Ck80Squbsd+3jA3WH8ZM6zhxu7cYaBfCpj9HKVgVe2A=;
        b=FjJqy6m2v89yiw5dze9vODLEZq0moPwCGprSVW0pTdT5LWrV03iHMRTuN7FU1AL+Yi
         ugWkHmol8UG9yZp85rhj8Blo3N1FBF34u6kfby5wzvNZMAjU2I2Po3H/4+RmRdIx9bH3
         SR5y9s2lHsAfH//UbGGDq2xrVOm3XBWjYOKiZAH+nAH0P27HWoUFrAVKNEkqmckRUwmv
         WIWtFOllvcL7NSMDrNYf1LC+VGs2c8SS1V9f6UdMGp3dsO7mhHG8cO9fQ145YoDwGNZ8
         azKlccsV1tFbkkPSFesomOJALx52FUxWFlnvXuB8sEmLOYFprqtxruA1Vs0b5caUDvQW
         JT9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796423335; x=1797028135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G0G6e624kT0Mh8QTqP7RbzYyDrWt4qRG2eMA144E5Lg=;
        b=GfcYwwO76dsehdjQMaKgiKVEivZlVKDCsvmG7+uH0TeGOK1p/+6pI2/PIKpUQMU48A
         96JB8q95esl13BYy3Z0VbDK19ZG3DcnUQFtcCdBuOKm0VRSPUaXhPKdLkZIpxxmaj0Oa
         8Z2VEvJ2eLS+c9qwKEKzoH2xwVWvc1WxtGTkuG9K2balb6zN3UcDlbo6vXxYT/i8V7U5
         FUITmUX7admTnMJPGRHJSi6hyDQVkiM2XjVUbdewV8SvFBIFhdkbtyGf+aAdLOU5AtIg
         qk1USKzCB2rj90Oua4k2g746LEnv28o/pXPuK7/iPDaDADsiElKp5tBGuTqtblqfoSLH
         EOLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423335; x=1797028135;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G0G6e624kT0Mh8QTqP7RbzYyDrWt4qRG2eMA144E5Lg=;
        b=CMiEMMPE3FBSxf6DqXxE6+n/F9P0mpLSQHnI2coNnA6oKrYrgjFuDOcQ2EhZFzwbJ/
         IiFb0uQdWTcs0IlFOGSzZM8CYcWa2xrIJU8GA7ppCvadODOmUdIuIICoUeE+Yt3djktW
         hj52nC2OTRrVXuaIcWC0LqeqP6ahwvOJm0IFSZrcffEc9OWGJifU1BJInhUablE4+Ivi
         G6rekh4VQSej4iwWN6PMWL5ipCloWTcQgnHbhTZPgi0rf1d1jBS5QCvf7o6CN4uiq1ev
         2nldr+rdc6OJBEnSeFQa0XWaB6QpzyQ6HwiwxWfmyvKQLl7ODP6Zxb2zGwf8IXQLrFTG
         3cMQ==
X-Forwarded-Encrypted: i=1; AL+hErH5gv5X+vtn5VT4kqGf/3yb2gAfPmtYZgW4LwqcSxV5KyuHYnn9be0RuspM7aiLngUuixgyzbj04hCw9UqtDCA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHBLQUO6ymUJzZd7WBr0vaKnbF5Y0ayRwBoQVZbjyqISs5lNNK
	uqT/ZIk8NfXen8fhquG8mjLfbxZK2FkDRd0mp/JsdDwqYBdkDk9L3jceMge0Eo2HqQBVF0xJzxW
	GQQSTip1CAO6XSyzAUuW2NFUubqi39W72DYI3zF/x
X-Gm-Gg: AZFdTZeAl9wmi/9HoN6RRC82jUgcaoTLyKvyw9M0zfbkaJSf9+eVtJbTEO28Q9P/6en
	huCOtNW9OnkL7on54bmyV8RckrmB2qqMPzV3xhgKn/lhikbZG+gZdT7+yfHJ/8gEPUd/BgWf/4R
	LP65FX8HI9Hqpz50slfBhX0ZMOl5g2Gj5fEKsd1DRdnCkQNdFygDJYRGQgXjQ0el6cugpiBr++4
	3J/B027HvOFNZqOISXWTyf5qOFkEuKyNHgA3leVEsbq/F/xtCbQnzy6bzHPaEyuHQMtBUIphT2t
	soNh5h9M7b84tp3iAUOfCVx6x0qTPjlB+ry28/eQ13sfEKh1fZQJxkVjQ44xtt2/72HAvQvBkOu
	ZsI59hxyv+Z1taM3V25orLcgtStGesIqXm1VVtA==
X-Received: by 2002:a05:6402:11cd:b0:6bc:ab23:6ff1 with SMTP id
 4fb4d7f45d1cf-6bce062ce15mr2590a12.9.1796423334473; Fri, 04 Dec 2026 14:28:54
 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <62d1a0251d6eef295df7215f274cce53dec2d6e9.1796329894.git.tavip@google.com>
 <CAHS8izMK78wmAiYvsLL4XAamu_UwnyCE=y5+YYDBgHEKSzS6dg@mail.gmail.com>
In-Reply-To: <CAHS8izMK78wmAiYvsLL4XAamu_UwnyCE=y5+YYDBgHEKSzS6dg@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Fri, 4 Dec 2026 14:28:42 -0800
X-Gm-Features: Aa3M54pEiemXI_ZobElxMwQqyjnD9i9qtsfELI6fS0HX9w_Bfr5YCY9RKkAYKtQ
Message-ID: <CAGWr4cSNQp0HHWSviVJXgpFjOAu0J-UPSLBpUB=CQkHhN8j7KA@mail.gmail.com>
Subject: Re: [PATCH net 09/10] selftests: drv-net: devmem: test unreadable
 kTLS RX
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 10:49=E2=80=AFAM Mina Almasry <almasrymina@google.co=
m> wrote:
>
> On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com=
> wrote:
> >
> > Add an end-to-end devmem.py protocol regression test covering unreadabl=
e
> > net_iov skbs on kTLS TLS_RX decryption, verifying that configuring
> > TLS_RX on a socket with queued unreadable devmem fragments rejects the
> > record cleanly with EFAULT.
> >
> > Bind the devmem RX queue directly from Python rather than via ncdevmem
> > so the test owns the TCP socket and can install TLS_RX while unreadable
> > devmem fragments are already queued.
> >
> > Assisted-by: LLM
> > Signed-off-by: Octavian Purdila <tavip@google.com>
>
> I would drop this. ktLS + unreadable is not an interesting use case
> worthy of a test case in the tree. It's just an LLM-ism to add a test
> for everything it does I think.
>

Fine with me, I'll drop it.

> --
> Thanks,
> Mina
