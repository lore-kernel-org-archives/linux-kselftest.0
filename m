Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967570;
	b=Q4w4vLDrKXGUnFCRunWV4qz4DUbdTOWX5W1bf59HhCpsnYXicaxp63XcBIHxGfkQ8IDO
	 vXXcmThXiiMSNr3Dy9ZzBe6jQGNH9fffPCHJiEFE6DlZ7QTFL9b6EF06Dqjdft6qzW0tl
	 bIyJVXVXQ1th1aJP7hXoXoMQOwdKurce8Se1qBdvul73YF9E5go++gPoJR1ZBUDl9JjTH
	 38y+E64Z7EOFg9+1QWDz2nnmISUwtIlY4M5SuU2CorjJ3D9s3NIQNDpgzwLnR6+pzKI18
	 vGtrysCjt8BBTVactMo5spg4A4l8NHUQ1vC8fi7bRVyGTNsGJnct2p4/pltrTs00FbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967570;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wox7lvh0IVw2fWWUnvu+3MLeknu3Y3YIoA5FApb2tBc=;
	b=p3pwxJGXWFhUqwk/pK0ddYpIc26L3mR9j+lRMxr1yMyYAvO8MESvWSOGAILZrfTXBn5S
	 +0cp4iVLbHBrKBRxlPRc6fBsnJnQ+cHZU4gyZYbmK7jbemuiVXKsV81AtWQ7MSsLhhO6o
	 6otDkCSO1T3kJMTceo1nY67pa6Sh1jxnU52bExd+/gX+FK5GQU1LyWGzQGY6BqIIV3uG9
	 Ch7Nsut9vebQw82HT2UCZjG47cWD4646UbTuoZoSfzLiDLrGTgCUnZdUw5IrX8L/rxq/b
	 9Kd+HY6BomSjGxgzroYdvUggsqVP8b96q1B9Couf90xjecLdcrf/CO9MkM/nOere0fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUmNLS6h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E2E606A31A;
	Tue, 22 Dec 2026 19:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUmNLS6h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FA401F000D9;
	Tue, 22 Dec 2026 19:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797967570;
	bh=Wox7lvh0IVw2fWWUnvu+3MLeknu3Y3YIoA5FApb2tBc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RUmNLS6h3UiOgjchkELTsbRw+tdY5BgzOe7fwDy0t5Bd51Q7mEbh9Q39wwbYFyzKE
	 vkEyBhEGpVyqM+DwrV5cFfNm4uNMEXeMmVfQcuHZENIV0zT4jst7/qU5BiXf6j7Kxw
	 sOLNH5qG8PTMCNkKdFK8vQJEezDnqBzrEYxLasA/7U5SK7fBeoEq1Z0Fyo5r/yq8aK
	 DPk9bhD3H7cAqH+vmVaQUp8Xt9n1P+8Yt/pzzOvrN28U1FP8fVjqpIQTzmHO5zf6lJ
	 j0dYlCNPC5X/McRVCVi0yU+kq189VoPGIvUok25jn/FsIbP68pR7V5eKi5BwRLJ6Em
	 AVmymGc/VkdBw==
Date: Tue, 22 Dec 2026 11:26:09 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Yunzhi Ke <1578597627@qq.com>
Cc: Andrea Mayer <andrea.mayer@uniroma2.it>, David Ahern
 <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Shuah Khan
 <shuah@kernel.org>, Simon Horman <horms@kernel.org>, Stefano Salsano
 <stefano.salsano@uniroma2.it>, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 2/2] selftests: net: add SRv6 HMAC validation
 test
Message-ID: <20261222112609.264ccfa0@kernel.org>
In-Reply-To: <tencent_3EEC101CD59C1302E39A86093FF8028DEE08@qq.com>
References: <20261221082818.221-1-trueringeni@gmail.com>
	<tencent_3EEC101CD59C1302E39A86093FF8028DEE08@qq.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 16:58:10 +0800 Yunzhi Ke wrote:
> Add a self-contained test for the SRv6 HMAC receive path. It uses
> iproute2 and the Python 3 standard library only; no scapy or other
> third-party module, and no tcpdump.

this test hangs.

It also looks atrocious. Inline Python is not allowed.
