Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796423084;
	b=HHEH8OA8IGr2FTIa/9QCfgffcBy8bbJeELMOgi03yMtlhdphi+L2d56eEgL7krIeIFfS
	 uRktj+C6/Nibk/uiZo0pSisewZwfRiMNvs9L+umn1udCxEAAafkXDORRtr6QkDDR/PZoM
	 rd0lQeB81scSfFAE6XrrirXM/SHVnBBK7UTjIBCkVym31+zBGzF6Ugq1zxD/wzshI73/w
	 ZrWwsuOqNhrgt+Hf1AJXQ0ap6fKovoM8KzAoJMvK16M727LJGJBNyjPRY84lfADT9EWFv
	 djOzhs9IrpL4Vz3lPVWd3e5vayK9904zDkIJLtqmm2PHSKTHqzwNO3vqUnSzOx7REqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DgamLci8ztMAvVAFwRgUTszIJxguOBErlwmrgaLFR6Y=;
	b=chtlRR1ij3prHOYX0X+yF7VLrP0p5FBjksDmx6ZYvV958VbWC37rZQhKlat/qnUPKiPS
	 gLuAFG9xXJJHKBx3/67t+eEKD6UbPdbnvE3lsVkfuT6opTPx0Fr0nYDQO5ZlJSuWUnT9H
	 GTNXPwl4HkX3+Mo+a1F7SiQLYCGwouTOwm07tO1gUQ0Upi7WBLzg3GwnNJLNiWZrPFOQi
	 aHgW68uXyfigAWqoXg0+ShBO40u+qbre8u+8EYkre2UYaJpND5T+jTuuXHomYuaGZsHMf
	 n3TSu/rTGGi94KbWoE6x8/17Ehe9y5KxR/MbfY/SUqykY10a4U9npB6Z0LRMJ57ToYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LeZpcpQt;
	arc=fail smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7276F606A32C
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 22:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7276F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LeZpcpQt
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so1250a12.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 14:24:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423083; cv=none;
        d=google.com; s=arc-20260327;
        b=KPwzzrLgI3VYj6znc31vtDPtipz1+mjeKFyYyzqQo9w2vVIAIS+FKM+Y4T4Qji8oNl
         8IWNl3mlbV+CCrTc5CwoYhuWPWpVUTeSFd2ktAkD7y26C8M/bxxv61y5EOj9MrEECywF
         sKCPL6q7KWzVB3YT5oN8Lb99AWZKS2MVD+AxYxS+kepe5rvKyJbr62FnZWmmZkBTNgiQ
         vYfwLnlgzlYXJlWWKda+AHoIKXiOsEelStg/2kkJjvqiO9BlFFQJ2GMyV0wkRYoRnzc8
         6/sPe2V5OW2B7zZIswU3+mr/kB9etP5Roz6iWIW4Y7OtT/hCSZZBr10th5kGMi1ne9+L
         EYiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DgamLci8ztMAvVAFwRgUTszIJxguOBErlwmrgaLFR6Y=;
        fh=YhDh3Gh3IYYX07CPiG7o+GlLWZ9UXPHs/ceiD8tdjLc=;
        b=aph6rxu9TplwE6++jCqj7rvrwEYW07evlOomtaDqaORTiausxKC4dwNEXGqa/OOKyE
         AF61WX0gmiuH2zZRvu9wtY0c3B9KVchm1PgaDTG4clK1WiWDz9hJTNcNlnNRBKegDT0P
         RpRgmQIPH4j2mgNxLlLs8+e6bNcnmJpeHzSU+5hETs25CamybqQcW3SBEOWarj15j291
         YQj8//738HDnBRxNCJzC0ovdX0tBxSHf1I0rQw1zYCkY9ei7NV37P0ujqyO4Z4eonvRs
         b7D0i1QWeDQkMnyMglWe6/fiWP0fZHXhwvkquMaoYT7qTrheEN9p3SVpaBu0sEhBrydT
         qp/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796423083; x=1797027883; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DgamLci8ztMAvVAFwRgUTszIJxguOBErlwmrgaLFR6Y=;
        b=LeZpcpQtCv3J/okIz+IMzdZjGNy/UpIxJqLEgGYqVwGGuwpR+J9PbwQjhIYKJJIRoz
         TsbSizX8K9OGnTqr1PvCkmCq3VIRLwX+uoRrMn54Zo8NDDztsIiayZla/LGu8BCt190m
         T4qE4ILBRDZOHdouuSr5DDR9Bq1E1YMQuix52djpS+zrMq+j6Swfujag2RGs66vAbK5k
         KsamioeGodu2GmIaLobX2BWopb6KOcKVjHHBe0a0Ro+EqHcyjL+G2Mo/18iOI5pSVscR
         G9/7U9kWr6f6I+A5o3vF843lMRswk4a5IkMAfVPc4aObSunu2KUuCPVEBwmRCjwfcg/O
         zMrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423083; x=1797027883;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DgamLci8ztMAvVAFwRgUTszIJxguOBErlwmrgaLFR6Y=;
        b=10ULC9e9+o9kKaijPxpnwbifuLabmuDB6kZUGLD9KjKbRVUWKAcCcDN5F9JcwwzFrS
         WJd5v8ekQv4a9xqS0rzrz17kka278ACEIxwXFEfEx1/tPJkCFskFggCQJxklQk5EUhM8
         Wjn/vVT6A5eTjS/IHKqzZEhQf7M4jCh22N2aPyQntZqvrI26vHGBMPdNKZWdiL+yr/JS
         ORVtGkrzb8x7Tqli1Dzpx9rYJPL/E6nE46YrC0l/LSHIx2fcns4f2u+/G4TYYzCAhlMz
         jobbmiM8TY+jeqKu+WykN3h4dHWja3ugwx0B6i6NzUqPcmPqaWXQj1DGaQXThGq6fhaK
         y5ZQ==
X-Forwarded-Encrypted: i=1; AL+hErH1mpQqZUAeN3DPociHrmsVI8bH6/tqQo8eDGp/UhVZadFl3mbbiOrKgfRnbYATCiv9kcxIMHsFuH3DtyUX2Rg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnsEl9bJ41EzhiaU/8sUBgH0RCxOtrIOLrx98bKiq9f7kbETLL
	AmNxqSWt6ztkgu9l8UwYi/Ps8CoK+hTIaj/Yo+kJKz3uouFjc5pWz6AOfoTpJU9c1n89C+qOOmt
	6VXMOu74JKtjiCTkLOvWP0SWYuqe039JE0xybxnhu
X-Gm-Gg: AZFdTZdHEr/RdUR6m+Y7HWZSgYEH5E7QvLKFhkbv9QHPnasDNtVD5yhaJWNrobMjuXZ
	I192XWyR7Rn6s3AdTvDHfOE7cIFVf7XPLBnuFPXF+j8/0dEzX3hz1P44KVtco4oWT1jsk+MuzqM
	QZe2W0fXQbAyhkzAqd28wJVKuw0kkJl8iZ+821oKteqQcRUBKZcRkO2wsYtDBLmsYyvVUWvbyQX
	MKSuLyoBMQKd8f62pCDmcJxjS9WCLh61qnrDG33JZhzmaA5A/TEa0/OyRmivzyTNroDUJjyZHSe
	6dFtbL7SazLOB4lQ7nVnQgp7AXIm5uXlmc1Wy3mLIvHgpDW/zu6XHlhmimXX6qdgQUQewtX9ylg
	JazsvkgQKrW7ZqVsbPSdBnmUxlB8WmWSy+BQ+/A==
X-Received: by 2002:a05:6402:4441:b0:6bc:c229:a101 with SMTP id
 4fb4d7f45d1cf-6bce097ec34mr3723a12.19.1796423082266; Fri, 04 Dec 2026
 14:24:42 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <ca7838ea6e679590625fe463804e046b9bbe0244.1796329894.git.tavip@google.com>
 <CAHS8izMXVVtucxWrAn5RWsV8Rw2=SNep8JWtp3b16yjqUEh=yw@mail.gmail.com>
In-Reply-To: <CAHS8izMXVVtucxWrAn5RWsV8Rw2=SNep8JWtp3b16yjqUEh=yw@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Fri, 4 Dec 2026 14:24:29 -0800
X-Gm-Features: Aa3M54poLyCu3srdHSvZxikSkFZsytIOcw1LVWTKuNRoKQQv2HwTZuhNM693osY
Message-ID: <CAGWr4cTqg2PKuiFr_x33P=D_7qKj-H07fSuuhksD16=VqcNxUw@mail.gmail.com>
Subject: Re: [PATCH net 05/10] tls: reject unreadable skbs in tls_strp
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
	Herbert Xu <herbert@gondor.apana.org.au>, Edward Cree <ecree.xilinx@gmail.com>, 
	bpf@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 4, 2026 at 10:44 AM Mina Almasry <almasrymina@google.com> wrote:
>
> Honestly I think these explicity checks in relatively high-level
> functions, I don't like.
>
> I think in this case for example the real problem is that
> skb_copy_bits is failing. Lets make this call site handle a generic
> failure instead of explicitily checking readability.
>
> Probably something similar should happen in all the other callers. I
> think the call site should detect some skb helper failing, not
> checking explicitly for readability.

Agreed. The other TLS paths already check skb helper errors
(tls_rx_msg_size() checks skb_copy_bits() and decrypt_skb_update()
checks skb_to_sgvec()), and the real gap in tls_strp.c is the
unchecked WARN_ON_ONCE(skb_copy_bits(...)) calls.

In v2 I'll drop the explicit !skb_frags_readable() checks and instead
check skb_copy_bits() in tls_strp_skb_copy() and
tls_strp_copyin_frag(), aborting the strparser and propagating the
error (rather than turning it into -ENOMEM).
