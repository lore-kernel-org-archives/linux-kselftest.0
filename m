Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889884;
	b=PQu0q9Ki94KNjqzKLU4VvQCxMiYDR01Vxr7uNDLwZ9MmPgP2Qr0jjQ7EYE1zKI8c5zZ0
	 C3/GzWisKAomck/b//Y1j7klMhZVleLnI7gx6sLnTHtiJSkab/SYNp+EonuymKD6ilUhu
	 gkZLu/vYxQlesfZ65gEVdEc4su0h7hVPzGrkcaNIc+F4PjmU8AhUjXOfZnmf8HhCS4qpR
	 8rf4UwM2Dg6uvlVq2eGI0YdG5w2l3uce1dTQ1jlG/OVrd7DUyTAFIt6fJh/VbwfTpCGv3
	 wPnFZpqecYFs0q9YMst/NyiY4ZHck2pSSYu38SYq1B2bdjOeq0zAm9a0gQmL7njAtXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889884;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7xb6CrOkNIQcbLEQnudW03YBAwLFTvb2Q0ztWQTziWg=;
	b=nodhS7YgTeh2t8k3DNSxMnwkQ7knPhj511KyIQQ7w5gXwtqyofQ0oBQoN52+rb2JOlk5
	 Sq6vs4+MZzfBUE16NcQuGSAZAoVWgCPKNbrD+TZpiD5B5oslGHfgk7xeVRpnB/gkxQm5V
	 Frg7p6Mc4//m9A9DVZaZPgpDf0SstopMdd6Rzn0hE0a/K/9lLjNcQ6OQm+f6VupGqkHdp
	 27itYJSfSl9fa6D3Ive+cLu10z8gBFAlfkJzT8tbyqIE3UKvFfk2jPLkRqoI5ITaAXhz2
	 IBBe2mH0Y/Tu6qFZDOCceotP1Z5puxGR/k5HjAiv2KIy8yNrm5cl/5sSq+xMdlmtWmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CcCCjN4v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFB0606A33D;
	Mon, 21 Dec 2026 21:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CcCCjN4v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C739B1F000DD;
	Mon, 21 Dec 2026 21:51:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797889883;
	bh=7xb6CrOkNIQcbLEQnudW03YBAwLFTvb2Q0ztWQTziWg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=CcCCjN4vb84clQfnhp2+YGxzBJoOJ8IDJbT+nsZDvkCYuMhhlwkb/OdjOgMKsq4PY
	 dgiTkAzEXifcpkVhr36UqRM/RaFRGPE+LSu+5SFz1Z+eZVcFGMuJ25mNWHTbMAV7ol
	 SlITOOlKTc171/ggKkCvS0k1h23mBnpW0DuhaHib7513DSMNO9EZDTlJgY2kVLguHe
	 ClX3PJc7J+74UDio5kyU3eRC5KpWuSknr7V28Z4Sne0c0eZTpwgRicUN91cPqxHChf
	 4eCKrG0LXGLJJYAGMBPzGHk/PzdfP5/puVdpf7vBGN3aTNcMIyeSH4EXJORjAxzMIq
	 Cv6QoGuNUAhjw==
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 2/2] selftests/liveupdate: verify seals cannot be
 added while preserved
From: Pasha Tatashin <tatashin@kernel.org>
To: Long Wei <longwei27@huawei.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>, 
 linux-mm@kvack.org, kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, hewenliang4@huawei.com, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261219104039.40070-3-longwei27@huawei.com>
References: <20261219104039.40070-1-longwei27@huawei.com>
 <20261219104039.40070-3-longwei27@huawei.com>
Date: Mon, 21 Dec 2026 16:51:18 -0500
Message-Id: <179788987842.2593083.8933576121192547386.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=716; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=cyl6o4einkDLUzOmtIg7we+SZU68WdWFG8s4t097Lrk=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKZ9YGJ/Z0TLZGfKKThoS5GL+QWevyBUq3gSJl
 /WL0KZTKKSJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaymfWAAKCRC7dyhM23N6
 3nPVEACKmtW5OiEwHY4LDLwjhUJnGtjScjLZ6WZgmOZPeeAWeeQPzysO1n2LUr5Ive0L8iknkfi
 ehQlp2oZ4PkEhEwfZBt3coL99nJwziAvIYJJsIKsp+QSulQ0jgwhR347NipfMZtKa11M9tmc0m2
 mcr0dKXIxjx3fa2eAvMfs5wq3hj/gFoRKLP6jO3Elre4DVeoaMQqro4pUt3Ou61HQuHNVL/Xvq/
 9qNFrntMXB2rEkoA5tFbTF15Dp8U/JX7CJ6HeTQrTd5QVD19ObxKn5Xuy6iZH9uknAsWoJbtURg
 u81UbdgD+WZdZ0K8vC1RA7SHlQdm/zVguv4EySZE0Wox2xZJke/WCrWMbLH4ffSrSMtnpsttvgK
 00p//CNpr+7x056o1mfvJSLHanpE1ABkJ7iz1k5tuCCAQBlBXNLaVpjGYeakyeCl5+zosELDFtE
 KGbxkahTUYPL9FAXPHgH/S7Dw/Kb3zaqXvgbXMR/0bE/rVZ7cOTHjFMNDDz6+reptxDb7VscD8u
 iYYQpkHuTKeV3LpFNXRWmwVMjxkOyQORqZ0ZrSO/I3Nv3rYSdsLmQF1peDHDOtMQNt8zoUjTPPD
 CHGnpotMtODuJQ0OzaQg7wgrA37JU27EjAGhyBf7oQc8+Ar6pnhHphYV/mCU6KaXg4GSiWJTUNv
 H0xSJHHS2W0kTVA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

> Add a non-kexec case to liveupdate.c.  While a memfd is preserved,

Drop the first sentence, it isn't needed in the commit message.

> adding a new seal must fail with -EBUSY; re-adding a seal it
> already has must succeed as a no-op; adding any seal to a memfd
> that already has F_SEAL_SEAL must fail with -EPERM, which takes
> precedence over the frozen state.  Sealing must work again after
> the session is closed and the memfd unpreserved.
> 
> The test creates its own memfd with MFD_ALLOW_SEALING instead of
> using the create_and_preserve_memfd() helper, which creates the
> memfd without it and thus unsealable.

Otherwise:
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

