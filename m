Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796732668;
	b=quUzGadDQrD3UGaOIXT5QPGgXymoUWCCctFnmGipUWCzXWRCVRb1qtC2AVy/b1dBZVN2
	 vmsCz3U/aOG1gcGyEJZ2PFJvT89SQtE07dsZPKz1ez1Ycm9NJjoZWojsVOhzFnsleSt2v
	 NlJRURjrIz2mWaE1SuTolH1rCvF2/IgCroXpV/XJpsfxKSo+Xj1ig9FudmlwCE91nHWsQ
	 nvfrulAXrT8qT/t0ER5wTLj/TmbJWrghjXpNqvX8kKYyDdR3hVcP/W1P9tGbhMIMhK7dj
	 gYplSnamyrPf0UlzWKYovRlc7r1psPo3n6qwDd8+amFtBVXQTUZ7XPrT/vZavDHqwwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TksrcdPaQzCYdYagZwNFcljJIBv2S8sRBEQpPIvmL6g=;
	b=pWzY2R53Pz4FM7wSfgAz/NMy3qjbNZnR5X5GXW74WmM2JXk1sRsvZvhK4upas+ozria9
	 Ka0SSFUn7lAYRZRdTpH+YsH4rCUdT7VpErR2+r1o5dKyoozgK1yrsVkeCtANKzB9iF2yL
	 /k9srA971rGu34iclrKxChbh6TMqQ9tPBobt9UkbVyGCsfy1LUKgG9igytRbcobFkmajs
	 hxlO58cBAXTtMYvFioc02bbk/+V89UP1dZFURfVjUizmeEdLalV32/rnBG98mtfhnRd1J
	 BRyNYFoFBF80eR1Lr3IFZckES5rJ651JAbRnyac9RM714KixN9MTtbCQ8czLPasPYPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="HfvSr/Go";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC1B606A330
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 12:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CC1B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HfvSr/Go
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a3c08d6928so6406774c88.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 04:24:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796732667; cv=none;
        d=google.com; s=arc-20260327;
        b=jZJwZ2uEXUQ7U8aMGqrsMp9LhjdJ8f00LEeWZx9zXLjxcD/Yy5z+uVfMxO7uSjOFpq
         ZfkbcgHsq2kIHt3qeeSY2K/0N0pWsQRZH6CmePDBRFy3WB6pwr8kMIBaHs8VI/6Oin05
         Q6gLT1b9ah892z8F7txHSCjgKW6psQ8xhcAz+7R+o2TlOe9u9jF1xAyT0N3tFZLwWEyR
         UzHBL/NM6k9mq0efaHkTgiA8VwbyIMS+GGYz2yUmhK6zglgGOU4uWGMQYzPlv7jx+YL3
         AQpja/8xDehEfcKxge8yJhBrsZCYptDbj7dF8rWaGNhXNrFLFMbFkU1SW1Scn7tmWCDw
         nZMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TksrcdPaQzCYdYagZwNFcljJIBv2S8sRBEQpPIvmL6g=;
        fh=j1+IFige93Eb0ZOZTw07Es7cPoKJ+mBVuDZmwtxzVwg=;
        b=rYvueOzwCsZDNS/+gFJYphMUFZDcvxmzVR0Q59YBKSNqwvKcNXQK4IJ/rnNkUUF7Nt
         rbsK9T4oPXqmmiufmp2QkPK3O+5KF6HcWbLFvAoA/7HfVjZm7rbXqVD2qa2n248BSgm8
         AjW9zP07jbqz97uN5vcEU4Pxp992DzSWvwyqJvGIgOgUQzoOzLvMVDFWgXR9X/s43sSY
         jF2lKexMhgZRmJNy4+TYBhDlXAsuTCewukCJ6XS170Yt0t3fiw5EBJTrWHoi5sq4psba
         3E/23RRjLmKZ4q5n2SgXl7Kc1VFUDJTU2bm3aPNqM0YFVuZD2P4yAidxXW1U/9LRNOcB
         ig3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796732667; x=1797337467; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TksrcdPaQzCYdYagZwNFcljJIBv2S8sRBEQpPIvmL6g=;
        b=HfvSr/Go6Y+MDUsbtlf4bU4vWy+N4PXELPFrfF4xQxZnYjiDjybSjDvefpRgXSx7JC
         v7KSUmP/EYAdbzla34F47rawJcCWvmYQfm/YVWb0lVubjWQN+XEjkshcMe+2yC9YqJdI
         qceNnPHiVsbdUMA0kya+cqm7UBl6K/uocP/H7oimas6qV0Ojt4RZZRX/6x8L2B0y78Q6
         crSN1IFJhF+S7c7HRnpH+Qy4t0PNfOjZBKb0AUe48rZelAJUG94W7aoOX8VwdRMz/vjA
         hWXiRkWDq47jPUfOapBDkdUo1NzeynOAgNqeAOPRneOUCS/HKTd+19geOd5FpZBS0P10
         mUOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796732667; x=1797337467;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TksrcdPaQzCYdYagZwNFcljJIBv2S8sRBEQpPIvmL6g=;
        b=jKz0A83YmSjG/emtqLfN4aj+Ux15nVRjrpH4ObuEovNzm9sdupj7v4gu/8FGPo7RW8
         VysaY2aJyTXspNnye5qhqRsUJD0FTs0llk9pL9acOr5sOlBkGeCeGeb+hnI0ekoboJX5
         RFP0Evk0zq4aSdbgRIAKN6xyhh7x4mybms9ZYijzVUk0/D/zzZh9FP5bOn7e2MuQxHUU
         pmXIkaUzcq4fwD7juDyvpvO3llN2eJEs8TbYTme4WoBMlxvyRhMOXqWLJMDx5JPIVUzq
         PWveSJ+wbDwkqMUqHnmO4y7Q3Xg9DXaDA8YijCvfhNyxV4xI92lbtpkao0cNorECiHQG
         WdGg==
X-Forwarded-Encrypted: i=1; AL+hErEX3MGu4j7TcuGyN+IqgDlJCRjrRpOD5VBoFhR1i071RxCD7SIdcqZJ7TLO49OXZD96YxsxRZAcJFSLMMuk2V0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8uFFOVS5Rbu3Ff7ynm14wqScFU6YiCMmMfjq1JHIqvYcJLAikq
	NNzi77fBj2TiPvHJmFicGoM1UUnNTQp66TiEolEyi2muVm6wqzRIBqPx90H01Wx2CK8eXx2PH49
	YKcsracC6gf3qLqE7C/Yu1Imbuli4VLFq3ikUTbMK
X-Gm-Gg: AZFdTZdK0LZ58TU4uyJ3xaxYfp68VWGEGCatA/YHH4IgHmoJKKeW+Bv03AwjAoUBRP4
	WXZt8BJZdGRUYEVNQHi5V5rkGOXlFZgqq4JSh9oWuz+XWcc05m1ShN8ToiaPnXG5rG6RRrFstgc
	v9LJvhjOpnxFTzOfjezzG875x7yaPdcMavOXrlbK/rWWRBimC+5CvfJ9mQAbH0ZTDkA/KbbZJ7b
	YtX7bISt6b7NrNSc3H3XPLEaRL0T1lt8zuzd3qea4DP/a/Gyc/ML+MscsquKr4hxqzcX0Hl8ZWk
	BKDKAnMUGhRzfOR/f5kbxzfVc0Q3Je1Dg4qvfURYJiAKiu2DT29rxHX+sw4sv/YgA405SFgHz0q
	+E1LqCLlO4I+b9TB8Xu67/Ih3pHoq/Zqk7Sxr1nCLDcr5XeLL3ggsvPhSrHLJPCE8Syyv5MTTUB
	UyfF+OgcrNmBtoSSOyPyFnuB1I8ZW9RNAhgyyLD5SE1fgkRAcdq7iZggk72P6lRwHRnB9yOA==
X-Received: by 2002:a05:7022:b1dd:20b0:1b5:d170:5d3a with SMTP id
 a92af1059eb24-1b5d70641b7mr12791170c88.3.1796732666786; Tue, 08 Dec 2026
 04:24:26 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207215739.3458898-1-tavip@google.com> <20261207215739.3458898-3-tavip@google.com>
In-Reply-To: <20261207215739.3458898-3-tavip@google.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Tue, 8 Dec 2026 04:24:14 -0800
X-Gm-Features: Aa3M54rYWo-zxrYSs6Za7oUOuwrNNLEXbFyFoEDK7w3MDpVy0O6P3YAJVLXIhLc
Message-ID: <CAAVpQUBnestedE4KAg+PYTxvTGU_d+Fct6cyxQBu8jjmNXTMPA@mail.gmail.com>
Subject: Re: [PATCH net v2 2/3] tcp: set exact recv_skip_hint on mid-frag in tcp_zerocopy_receive()
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Neal Cardwell <ncardwell@google.com>, 
	Simon Horman <horms@kernel.org>, Arjun Roy <arjunroy@google.com>, 
	Soheil Hassas Yeganeh <soheil@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 1:57=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> In tcp_zerocopy_receive(), when copied_seq lands in the middle of a page
> frag (offset_frag !=3D 0), the loop breaks with zc->recv_skip_hint still
> set to skb->len - offset, the entire remaining length of the skb.
>
> For multi-frag skbs (such as GRO or BIG TCP skbs), this overstates the
> number of unmappable bytes: after skipping only the remainder of the
> current frag (and any subsequent unmappable frags), the remaining full
> page frags in the same skb are mappable. Returning skb->len - offset
> causes callers to read() the whole skb instead of realigning to the next
> mappable frag, and causes tcp_zc_handle_leftover() to over-copy past the
> frag boundary when copybuf_len exceeds the remaining bytes of the frag.
>
> When offset_frag is non-zero, compute the remaining bytes in the current
> frag and scan subsequent frags with find_next_mappable_frag() directly so
> zc->recv_skip_hint covers only the bytes up to the next mappable frag,
> avoiding a redundant skb_advance_to_frag() walk.
>
> Discovered by code inspection while investigating low TCP receive
> zerocopy rates with BIG TCP and copybuf enabled. Reproduced on an
> unmodified kernel with the new tcp_zerocopy_receive selftest added in
> this series, and tested against it and tcp_mmap.
>
> Fixes: 05255b823a61 ("tcp: add TCP_ZEROCOPY_RECEIVE support for zerocopy =
receive")
> Suggested-by: Kuniyuki Iwashima <kuniyu@google.com>
> Signed-off-by: Octavian Purdila <tavip@google.com>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>

Thanks !
