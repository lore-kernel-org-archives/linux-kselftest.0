Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796419548;
	b=i7B+fSkqF9ZAhZ4KtVuc2pm/TZXUgvYwU2RWcbv+hD9p/XIOD5qPJlUdkzT3nSQ4DPIn
	 PcpskLo3IXM5v7yaL9nKyUzJfA5gy39pcMHhVghJgnhkKLW/EcXK+6/avnHOMG0aIRyKz
	 thdQbPPzrJuDmkGJUIvHahPYYNd5HTx4s2iUIGwJN/zXLennxhimM8m7l6T/V4JXkU1GT
	 MDWUhMmiJMPf+G//gziSEQhs/Vvugz3Q7RVabnrTumc61ZXxv5L155kJMnTqvJvj4KKiY
	 9Mbobbrw24KkkyFtru2B0N//KWi85H1aJnrMnlQrd3wIkx6wHOE+kX7V+d9RdxbRXYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZJV2n2CSVExb1IVC6iLI12yitOyXSHVbugedT+5yDFA=;
	b=5i/frvY6ceijSt3UqLlymsgZHzAT0fN/mjHiBE0txvMVACblPG0LqeMTntV7CLG47M+5
	 Atwbloj0apA9iYxyZQyGO6yl6gqKORkBtzpQXSwi29eTQD9TtP7ROFBKnTcMCvMNjsOXX
	 uiBFSCYUycyAirb0GoZ7OljZWe/jEAaCGUToHkxBQgsI9wtFm8ysURLe+EO7Riz1i/xGS
	 Pz3/2PFFUi77wMls0xlnmdYQYlKq5ejUugvpMwRVzbAmABCZkqlO90kcyq8toBVsoPH0X
	 Kty7ABSCWGhc/a1OuTKfQzEwmbywaiVndXOOSiPoc8MQJEnGOjZiSuybMJw+xy91G9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AnuNTocF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5BB606A32F
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 21:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE5BB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AnuNTocF
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so3234a12.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 13:25:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796419546; cv=none;
        d=google.com; s=arc-20260327;
        b=b1/mHAqabOpj+ZSrnbsWUid9GtNVHeOQzAQ4X1FP40vwZ2v8LpLXZNuTEQ/zARFK8g
         InUyJC5VaIebLBAYtiiO6FGCRSRFfK/dfmf0l21fm1QDtT/UabJB3nSqoy71b2aEDX+t
         l0/w1Q1qvHPVK3GV+jf6DvvtpQris5NEF6krVOfd0VRBqpHSFbjdkrIDnCleZf6J2Byr
         uHP4MdWDNz4RUu3J+z/5QUBE60YSTwXFHswBQLQMoBrio4D8kKghrvvXRYg/LXl8qNcv
         GunrZqWVSeLkdqkCskoPpL3CJiwk6O36zGrkNvrFpqJZgvuaLMwFVjXbiBOVDwN2zGRS
         2B3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZJV2n2CSVExb1IVC6iLI12yitOyXSHVbugedT+5yDFA=;
        fh=UxuRLq2pe6+4e5G+ry79quEh665sHaHHCB197W0eIzU=;
        b=NZY19V0PS3pFNzYT1FPGIkapY7Q8JNx+Fs9Ol8VojtSVfXWQF0Sj/A6U2JuwUVovj2
         m1FnwwJCeewfVzzCWAN2AYg2bMCSZuTn5OmCWt4CIx9onNl2zMjpiyxK/S5lYDnjyTg9
         n7xDY8IUP+8ZWiTGAN2+35t2t2Ml0pK3nZ6879QrAn43ZEK5qtxx312snephGH8uBIt6
         lyzlYD//FbP1l8JNWNGUBzM3wlRDEFcoX7SxTYuAyvllIW+dTrehgt5K7YgFtjlC5I9C
         YC5Mx+Jf8qPVBKy0W+PNcPnMfokq19JwtFZWekEzDMJWWoUqk5ieIcPfUDetkNzUL8xt
         H/WQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796419546; x=1797024346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZJV2n2CSVExb1IVC6iLI12yitOyXSHVbugedT+5yDFA=;
        b=AnuNTocFtIit4eL45+wOcbn4LUFgu6i2gFthlZcTs73etJrvlotw/OX02Rc9LBwGIT
         XoeeDEX72m8PL32rgThuhYsvLfiyJnpTYSOcyIgmbATXsgbSDn8gGA1Y00e1hGp3sgen
         tW0PtNV8wv9u/shKU9rnrnr/PWqIhLJGZv+ZBSPHBTK02KL3vw9z4G3wVx1tWexMqPbZ
         Ddki5K8RvOdVW03MXNcCM1hIjCEg7xu5CZNGewCXgKWMACkPLtUicZG3V90D8h1v9eYL
         Bzv4WWKHYkHlAMwGqbevbKIuoPzSkB++Nt15n0Uam05SLYC24+EndRQzVmQ+STsAwV0m
         qeiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419546; x=1797024346;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJV2n2CSVExb1IVC6iLI12yitOyXSHVbugedT+5yDFA=;
        b=JUJE+98BZy3/JZ0JZu0zvIJhEjOt02mg4jflTZFIPjdQXVll4mX3dHnDYXXBEbbYnq
         OzmPWyo2oYF7/G6JaVXq/K1sm9c1qFSSLgo8FasEQY/3FS2ZnXuvunXlC3Ct8qtGlNrn
         OKsbYlpBR34n/U7UN/UPbMMHZg4A0cSSQo/oFNCXz1DUXJ6zig8pysi6NCr0KxSZaanf
         qQoAaAxdSj3XPxyBxxYpi6n9LbNnGqpgITFAw3iFvtZkcyUq5PwowoGjT8Jn+LGR13eQ
         mX6PAxzg8Rqz2rptg/u0fWRqX7cOSnytSj1665p8ZgmC7bKzFntU0nmMlkAhSbPkVIdc
         DBqQ==
X-Forwarded-Encrypted: i=1; AL+hErG6OYc7hEC0/fs2SkWupGQvX7NLXZyzR9J6wchzD7dUSou0M0IvY9Fhhm+TuMCMCF+s88CvBP5hXBvt2WlUj2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrHesCiMAVxc4h24sr59dklx1uQYd4FUrn79vrjnWuidO+0Mcw
	tf63YFupFriq9Q8/t4b3y19I+EEjH4zDHelfLNTurvTpeHEhh/WKTY3DyshB1ID0Qp8PKbX/8QD
	7OzLkYcaYSOLBEDBqlDQTjWxtcWUudd4ybnThqcc3
X-Gm-Gg: AZFdTZchifx16476VEjn8XdJ0Ehn4fvBRNZx2dPpBm6ry+LJ243nHM1d7it6kR3jIm0
	9aaQcTo+zpuPTaUS/N923OmQu4W0qh0HnM5US/1KkhAiTXi4xfbaur1kL3IBAnBK4R2K+UNICVi
	Rg7SL+R/yLnappIkGhRYO4ekF4UPt8ZsC2ykmKSUHwNwaigbjzdFJUOSe3Rlh8V72R4EWJW0ErI
	5d5/y8ZvEmxOUU/vpTJlk86RyXWQJtF2S7gII1D+rJvZm0ZJ5ubKwlXtOn7U2KsZE7QK+1b7GPj
	+vhYHClsd3pZHXjYxsGrLaj+PK19wTOyZWtUFXXUwYaaEZrgbN8HVoEDVhL3YLAGzSI+SxtMMYl
	18+Ygi3AqN+q7njgUhZF1x9y3p9mKvIXpywpSpqzT9Ff7o99+0kU6+NKGvo4=
X-Received: by 2002:a05:6402:c745:b0:6b1:b3bd:1576 with SMTP id
 4fb4d7f45d1cf-6bcd92d392bmr10155a12.8.1796419545765; Fri, 04 Dec 2026
 13:25:45 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <45de3e0b30489d345270cdc5c582218dc119cc31.1796329894.git.tavip@google.com>
 <CAHS8izP78r9EC8B0UQ3Q9gx=bZ3TEpget9Y8oyNdBeUQHvXYEg@mail.gmail.com>
In-Reply-To: <CAHS8izP78r9EC8B0UQ3Q9gx=bZ3TEpget9Y8oyNdBeUQHvXYEg@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Fri, 4 Dec 2026 13:25:34 -0800
X-Gm-Features: Aa3M54qfMZ8eIAQC6dFF93e3RZT0UBSy6CpudlVkCwQiQPsnhz8sNoOtSvTDstg
Message-ID: <CAGWr4cSdm-=eJxmsZ4wRtJooXWb8RneutEGro3YAu_1Aa_0TpQ@mail.gmail.com>
Subject: Re: [PATCH net 04/10] net: skbuff, skmsg, strparser: reject
 unreadable frags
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

On Fri, Dec 4, 2026 at 10:59=E2=80=AFAM Mina Almasry <almasrymina@google.co=
m> wrote:
>
> On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com=
> wrote:
> >
> > Scatterlist and sockmap/strparser consumers assume skb fragments are
>
> Is there a realistic path to get unreadable skbs in these code paths?
>
>

Not sure how realistic it is, but with standard queue-based devmem RX
(NETDEV_CMD_BIND_RX + flow steering) and a BPF sockmap program
attached to the receiving socket:
 - BPF_SK_SKB_VERDICT redirect panics in skb_splice_from_iter() via
__skb_send_sock()
 - BPF_SK_SKB_STREAM_PARSER (> MAX_MSG_FRAGS) livelocks
sk_psock_backlog() retrying skb_linearize().

Patch 8 covers the underlying helpers via KUnit, and I verified the
sockmap crash/livelock on netdevsim.


> --
> Thanks,
> Mina
