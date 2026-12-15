Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361185;
	b=M65jX8o4tshA5Kh+TsAnXi4cnUN3hG51hwU4PE0+XoixH6O3R72l2SCk73xeic53Ccld
	 kSH5niow0B/yltHjIPJ6Rr7yZd5KI+2GEwVnecmeI+AMxgTCvbxexFy6FC4OAaSvVFilS
	 CD6Y0BEnEEKUREQ5r5DZ+R6aTWU+AjMESOG6UC7PZ24YYYvi5Y00CV7W1nXu78cPXh3Ax
	 G37U38fTL7YWRmbxrHEQhvmlU+hh6x1xjM1PNPMs8HnXRzYme2fGRK0CN7G6oU672N/77
	 YYcP0JtzQ9COANP9cVirw3YCIG1oVhyWiolxXOBbZ/n+BT/rEoDyU71vk5i1FgzuaBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361185;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=P01MOPB6sg/z9otbLUmedO8Zl7CgHSjLd81mzVa2gbg=;
	b=iD2wDah+8ihoRQxHessqQWgg7J71TS/zrKXkiEbVg1L0eSUXBa94eMGjEgbOZSNa8gcs
	 v0iOE47kUbDUnnrxf0QPKJoAVditHD6yP6ye6yjTp6lQSm6X4lq+huG7J55DTC/OYFyUe
	 ENTjPN7Zsy2yQb+7n6+syoi2XIxZM1YZggVVekkPzeqL1Ekb0knnRCOY2qdFQQlbMKGS5
	 xG83egSwXm7Gl4z5/qq+/qkgoh97xwtrWKg119HJlObJR6ptKwIa9mDy0RKM39ViUHFYp
	 7ttJnpwAz4mQVXvfpCuF0VUVMjlIW94V+aHxRxR5niF8iFv4gh2SQu1wgvV814Rvgrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1RbRVrN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B734A606A31D;
	Tue, 15 Dec 2026 18:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1RbRVrN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD9B61F00936;
	Tue, 15 Dec 2026 18:59:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361185;
	bh=P01MOPB6sg/z9otbLUmedO8Zl7CgHSjLd81mzVa2gbg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=O1RbRVrNbG6L/qlfVvJWAFBPBXSmJABRhvViewkPKe3fie78u0PdSHAxfyedJGpl/
	 gOWzlmhDYCCQg2FT1oMkEHNsaKgmkDhw3qK4ZMeNKurIcj+bsTX2pgYG3aYzyNXaxg
	 n8QzHO7gL/eyU4TY376Gccak27KsnT23caniMeC42EDTJ83XcFBNGeW2wESxgeVYIK
	 F+EOTEFf9Q+qtBBSswyeA8XFM27adIaUR80YpdcX2VeZHSmw4lGu1LNtT6K9CDcqyE
	 oWHYWuHJyV/9rO9ikFy9kUJDeySYMBcCewAI7HfiNSF/mqXAHeevoZRW2T1eoq8FWl
	 E/80L8ieUUEqw==
Message-ID: <ac44636e-ce46-4fd9-809d-24db069138df@kernel.org>
Date: Tue, 15 Dec 2026 19:59:39 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net v6] tls: charge decrypted records held on rx_list to
 the socket
Content-Language: fr
To: Dickson Wu <dickson.wu@certik.com>
Cc: netdev@vger.kernel.org, John Fastabend <john.fastabend@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, Sabrina Dubroca <sd@queasysnail.net>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, Vakul Garg <vakul.garg@nxp.com>,
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
References: <20261215-tls-peek-rmem-v6-1-7fa5151a02c1@certik.com>
 <ce58ccb6-e173-4f3c-9075-808f887f061a@kernel.org>
 <CAFaZ9eqJ7-sCRo-xmJ2uw-At=V21RcmmnJFAp6sZxV6RKJfEig@mail.gmail.com>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <CAFaZ9eqJ7-sCRo-xmJ2uw-At=V21RcmmnJFAp6sZxV6RKJfEig@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Dickson,

On 15/12/2026 19:57, Dickson Wu wrote:
> On Tue, 15 Dec 2026 10:38:23 +0100, Matthieu Baerts wrote:
>> It looks like there are still some issues:
>>
>>   # tls.c:1154:tls_peek_blocking_window:Expected get_rmem(_metadata, cfd) (2099350) < (__u32)rcvbuf (2097152)
> 
> Thanks Matt. The extra bytes were TCP ciphertext queued after the peek
> returned, which the patch doesn't bound, so the test was checking the
> wrong thing. v7 asserts the retained plaintext bound instead and passed
> 50/50 on an x86_64 debug VM:

Thank you, but you are supposed to send new versions after a delay of
minimum 24h, and ideally not before Netdev Sashiko did a review of your
previous version, see:

  https://docs.kernel.org/process/maintainer-netdev.html

Cheers,
Matt
