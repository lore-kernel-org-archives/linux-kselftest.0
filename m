Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413487;
	b=Jhb4bdwbQjvGqAEyfzQ1QJdA2k6epNKzRghzUcvEyU5Voi8z31Lizf7rcP+7Hro5QLc8
	 +DDy4vcH6EdG0QbUH0DHMM+ZxJqzHF89bRRxQhxZZDMKIgGfmnQy6zijD23m83/hngqSA
	 Um4c0/Cqz+U9hfkK0E1CkoZ8yLFXmRZtPiC0ENXVkDKRHDY9SFvKvNGr0uJGBYGQMrlLM
	 JaO02v/eYu9PnO1OdYoFh45lKbAajcg662jB69yLcLRQShSnMp4WkO2P2RRXjIpbOOyox
	 f1+fK9QKr3vFv13pki7HGgFgAl1xgUkD8x/qDIa7FxM9gi6bw0p1DZcwVf0h//x0/pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KEkPT6xXVGhR8PxKcN3aBi5ZfiLJiy8HcM5Obg64jE4=;
	b=Sesa2BMeJhEZFf7AZZVZCS+e5EFiKBazI0D7DO44ZA22bWBX8ilunXHvFtOoa+myCJEk
	 e4W/mdB8i49aTsbbAud+oPrjf615+CC/ccqiWlRuQsDTUlpOwEosxPifKEi7x17e/FJ4K
	 Z/MVOO6OLqehCTBh/vYNQCTd79FMMxkdh7lPsWEWvtCWrf++8ZreDh5Xw/buK1PkCL7S4
	 8MLdbJX2HnZgScZ2RPyCAG7iyYYVYy0hxf1SR0Y2COUrRgfPkzSXdjEtJbIbJgrML0Hae
	 5qc7TSsExidpVHtUkSCDdd+GbX5+A1PpA+mUOGH49JQfEacIOpQdM0yCTze2SdWMyYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IAOR3M1+;
	arc=none smtp.remote-ip=209.85.219.68
Received: from mail-qv1-f68.google.com (mail-qv1-f68.google.com [209.85.219.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF85606A32F
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 19:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF85606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IAOR3M1+
Received: by mail-qv1-f68.google.com with SMTP id 6a1803df08f44-92106d5371dso15824046d6.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 11:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413486; x=1797018286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KEkPT6xXVGhR8PxKcN3aBi5ZfiLJiy8HcM5Obg64jE4=;
        b=IAOR3M1+2NemHHuEEv1Rqb2WJBEOWZJiUktEsXJKOFf1W0pIMBQeWE7jnTjrrdCkgN
         zzW4QPbnuKxNEM6DRRdnZVeXIblTtnYEK1ODOGLTQjMCGDlRXwg3IDwd1pb0fOOOGaiG
         TG9K/O9erxnOK/tAMBx1qB+kRoyyCP2KdZe8vGx9te5Cp+cqb7Elzvv9PXTvi8deg9qn
         ldc0eun1mUKTyNTF1opswUB22B4OTV3/vyww7RRDMSrJOJSByCjXBnvUEK2+v6mQT69v
         mm20W7LIImy0f8PDbUPe+ETA3L6gokbfljxmYUp/ddOjloi8Z7OGnbXp3S0aEDcIL+dG
         H3GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413486; x=1797018286;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KEkPT6xXVGhR8PxKcN3aBi5ZfiLJiy8HcM5Obg64jE4=;
        b=YLC7IBBlQUgNNLnbCRHpJmqCk9hKGuUOE+imvX9X4w6dhCW+7Tf6hmXOxh6qtREjre
         scMgyV6wLXNPbia5K27II4pwvw9PX5Rt3SJCMtf9FHaOrhongMFhoOdCmiH8NEU8THyP
         JFanRqyILN6VyYfAVCv3Hi3mkmnuPJeowGUKF/gUyfW3le3xW479DjOt/sOMQdC7CgVY
         pV/tapQvf9baLh8dMho/6nfCdohHaAIzw0/TO+yNtyONTt9NAfVJVvFKQoYM7LRW1B3j
         5nJ9ARR8horuBOFBpRYY6fOhKr8lN30Hw9P5Frgt3wUaoVAcOlgGAo/pmokMmn+lJGsy
         jiqw==
X-Forwarded-Encrypted: i=1; AL+hErEzLbRavUSFxSiGBNF7l7x4x5ucsNODlx1hp6VAmquHRzhmTL24Eg1aliUwhwD4QYfKdf8dxG7ytu25yuJ8OA4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuXgy+2GfIqjCfMFAvLaYI/OjHq28FCk+mOR6FlEdrjhdA+S64
	Hprj8imBXuhrOz8GpMCMqT1EeqJl3ASn4bpg68Il8PnYAC0elgq4ZStJ
X-Gm-Gg: AZFdTZewad70dWr30aHCnMI5NpM+Cif7TzM3xXHH0oNW45n7d/IZdIzBhh35HWPTrNU
	svrVpoMhRy7jjSTARRQe4kAHQx/qzFldJGKx2pFQYJDpXx7ziyBf6Scs8/uvjCO1wcuDmBiSY1c
	hoeoF6H18co5nVwbFyfvVzMjF0sE7WsxZ/WTSRBxRM3h5FlOZhLiT7OZ1LovwO56i517+dzrZdF
	WV/Y3B/xiFdMG4zagurrG50UnwYV5JfwLa7+vuYnxcRTFpOxa+x2iV6nrS3AS7BRBbJuLDveyGN
	9ZQIH6Na5nGPlXTJ3fxkCWpCywL5VdIGVPBr0iYHeGMJD82txwBSeMHjY6y18Gt6EiooYslwIyV
	u8F+uyyLCupFvsYo/jCVtanOSfcY4RzctME4+2FmDAzX0VPTymDOQRqoB7b1GLcmHQRBpgacunv
	YxBKw7/Ra8EOSU2rXK4VTrGQ8rmqnskVgtU1Z97A44O9PZG162kr1+YoqDecknUaXNAUIE4qfXb
	8xI9gRFG96gurZfh8kSxEp3Lgg1T4hi2pvHdnBnWADMUrLm2MaiUl4kAfyq8TjtXHXaOaUEWSNU
	ZNAGcDW9TJfBlccsd/fyuJNA4xYP+iZ83tM=
X-Received: by 2002:a05:6214:2a49:b0:921:cac9:9bc4 with SMTP id 6a1803df08f44-921d4d927bfmr113284566d6.4.1796413485796;
        Fri, 04 Dec 2026 11:44:45 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05934e1sm30568096d6.24.2026.12.04.11.44.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 11:44:45 -0800 (PST)
Message-ID: <34853fe3-1c08-4d05-967b-cb43275532a4@gmail.com>
Date: Fri, 4 Dec 2026 14:44:44 -0500
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v6 0/6] tls: perform TLS 1.3 KeyUpdate in the
 kernel
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: John Fastabend <john.fastabend@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 Hannes Reinecke <hare@kernel.org>, Chuck Lever <cel@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Martin Belanger <martin.belanger@dell.com>,
 Daniel Pereira <danielmaraboo@gmail.com>
References: <20261105-keyupdate-rfc-v6-0-99b695f9eb4f@gmail.com>
 <au5JP__7P_PzwDUe@krikkit> <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
 <aw6-EhjhIh5TuHIt@krikkit> <f198d112-d8b1-455c-932a-e191b441a2ec@gmail.com>
 <axL2DV43klkpbqiY@krikkit>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <axL2DV43klkpbqiY@krikkit>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/4/26 12:19, Sabrina Dubroca wrote:
> I'm struggling to parse this and see what hooks into what.

Sorry, here it is in terms of functions.

When the handshake completes, net/handshake calls one inline helper
from include/net/tls.h:

  tls_set_handshake_ops(sk, ops, priv, tx_rec_limit);

It stores ops, priv and the limit in the tls_context. ops has three
callbacks into net/handshake. From then on only kTLS calls; it calls
them with the socket locked.

RX: tls_check_pending_rekey() already finds received handshake
records. If ops are set, it passes the record to ops->rx_record().
net/handshake parses the KeyUpdate and returns flags: "consumed",
"install the next RX key", "send a KeyUpdate". For the RX key, kTLS
calls ops->next_key() and installs the result with
tls_set_sw_offload(), as your user space rekey does. The record does
not reach the consumer.

TX: in tls_sw_sendmsg_locked(), before a new data record, kTLS checks
two values inline: the "send a KeyUpdate" flag from above, and
rec_seq >= tx_rec_limit. A normal record costs these two comparisons
and no call. If either is true, kTLS calls ops->tx_record() for the
KeyUpdate message, sends it as a handshake record with the current
key, waits for the encryption, then calls ops->next_key() and
installs the next TX key.

> I wonder how you still get 200 lines in net/tls

Counting C code only (no comments, no blank lines), it is 212 lines.
What remains is record layer work that has to run inside kTLS, with
tx_lock and the socket lock held:

- TX: the KeyUpdate must go out at a record boundary, after the
  pending data record is closed, and the key switch must follow with
  no other record in between. This uses tls_sw_sendmsg_locked() and
  tls_encrypt_async_wait().
- RX: the KeyUpdate record must be taken out of the receive path
  (recvmsg, read_sock, splice_read) and the RX key installed before
  the next record is decrypted.
- the ops struct, the context fields and the inline setter.

net/handshake decides and computes: when to send, the message, HKDF,
the next secrets. It cannot do the sending or the key switch itself.
Those steps need kTLS's static functions and kTLS's locks. Also,
net/handshake is built in and TLS can be a module, so net/handshake
can only reach kTLS through inline helpers or callbacks.

If code is easier to review, I can post the prototype as an RFC.

Martin
