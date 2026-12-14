Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211004;
	b=Ipz422ahUhEZ38iSD0VTVDcqY7nmPNFZiTevSj+fFtS340nrpFvRZpLNhxSwMV5T7zd5
	 bc9n5Kawm4OKxytqlvxb9/xxhi/PeC2cfSobEFjFsqO3OMsYBZ+L654rFsCuD3ZZ7isgW
	 mtlFdlEMtXbe/axpVqVrxk9uvddet6tRF61VAVEW9yy87N2x+PrGvJgIeQKxYqov0x6Qf
	 6s69XrbbhLTJGtqwiEfncY0MnSlv6D4N/PQEV5KSdKIKYMl4WQ6vk5BS5V2adVUJHNx1c
	 gIsUqXplWvOQ0LnmIFf+xjJ3dudGLVReDyOEaUqOwH+cRX4dcavPS2gDe3eA0UNe1wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211004;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LZv+yMHHiipm0QDKlAaHz6RmzpcoNbdiAdRmArKAnM8=;
	b=12DInwVIgCnI1rt/Xr3MRQwdvLCEzYfT1CwG7EWr+FFEE3xeBcBdH9vTVb8TjiCwC+jT
	 fNY0mjfdOCrrQSX5Ni3920/BvEKUh7+oOc5s0XVCEKBmA/xPs7tWxlp/WOjIAnyrymlBr
	 HQZkUKRwme74FcUZOsFZJej24l2POmF25NO/uFZ87KN4dp54Qoqzy2xwg2UHsZRZayBSW
	 U2gyeu6AOlSHe5WMZD10XtPcRBG5MNxC+rk7Q675qLpj9P4meC5Ox1d6dCycdRSXb70Wd
	 TkV8kpddUJZ7vNh8cRnJKivA0V5tFoqLRMFci4BgF+V8klxkJGsnE0nFonY4ErT8J1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6HSDrXh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BE4606A32E;
	Mon, 14 Dec 2026 01:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6HSDrXh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C83401F01564;
	Mon, 14 Dec 2026 01:16:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211004;
	bh=LZv+yMHHiipm0QDKlAaHz6RmzpcoNbdiAdRmArKAnM8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=R6HSDrXhwL06jmZG4r/XsJ77BwKR7bycVJdwggfwcZ15ftufOS2DY9agO0M63X3lL
	 4mHQQwO0CkUDsSkWODUdjCbI1fk98nSdbUKhniuyLUbcCtdNKfWumC+jQmchcsuhTd
	 oI0ub1PoNvObf/757TSZdRd4KLHWeZ9wSVJ+8sDM0CTjpbcpbkh7FECJdpbh+D7Z6G
	 yPLFvPpCuF6pRRC5AeTRkahxPGAK8i+nuDo7sfScfJ5zs0/GFjIuWHrwGPvrEe9BIZ
	 GEINPQ1TqXEvbGKjKWb+eIlhJ+h0jWiJxzOS2qr3hjG9VEnzsuputIUCxn0EjP1s9i
	 B5S45HoCVNs/w==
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
Subject: Re: [PATCH v5 07/18] liveupdate: Add helpers to track the files
 that LUO manages
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, Alexander Graf <graf@amazon.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Christian Brauner <brauner@kernel.org>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261123233924.3970932-8-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-8-dmatlack@google.com>
Date: Sun, 13 Dec 2026 20:16:34 -0500
Message-Id: <179721099443.2127881.14459294735711277437.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=571; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=DKwyLSK/EiZHI1PSK86BOe3n0uxOlJksqMh8wo5r3+o=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH0N1zdlMnuOkmIZjGxXSK6U86JWRKK526fgiF
 jmxiF4NmHiJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9DdQAKCRC7dyhM23N6
 3kVBD/0YUd16ct1WiXRMPODEm03UnJm6CAv/E5VvB9YXVWQhBalUTZ/cPs8nSFcYrcXLNVsx7y6
 Ss94lShj5G18UUmQwxnXgE8v1U99Zmiyw1c3Ah2he9UBTFlyKFHV9560iU2Ixb8FM49wFNrubqb
 9lOiLnt8jMytpKUM2LwMe4cpot1zfHPFz2PGuULyj6WkoP43PYf9GIRC2qgRkn9ZrDoRQ7Y7Zhy
 9+YIujOPHKVoNVLZFHT9YMwfhrnPR2/qivNO1uj089HFpJly0Ft6ed0ud/Q88Pze0KIbN/TeZdT
 UoxHQLPbwyxLxMRmcvFQ67DQgGrZq5p3YM032SYdZTEzDrOhXM3F+pXaisRNCmvpVtg/HJa9jdk
 s76RuvGlqQ8gVn7s7KC9hFsTOJXiBDEwVyIpf7GvHSQQwKvawR0LCgaIxI+CIsFZqPaMUEmpgFl
 WOynvLlCGDRwFqlXajbE9+mI3t3Nb9A/zzcuKYP/RE2tNJ3TK5dSSa4nRKKPxeu96SIkk1pueC1
 zIO2OalnirPH22/tSIAdM9B3wPFIbkJngJH2D3r6cafxsjhadp6UYBYVrkE01xWfaXinNq+nwD2
 ad5kKLo3u906wDqEodjZgRBn7eb+3e+257+zcGozLA5J91flYbHP/4XXDBnw9fCAdjuDU0CdWCj
 gF8Q8dRSy33VaTA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 23 Nov 2026 23:39:12 +0000, David Matlack <dmatlack@google.com> wrote:
> Add luo_track_file() and luo_untrack_file(), which add a file to and
> remove it from luo_preserved_files, and use them instead of open-coding
> xa_insert() and xa_erase() with luo_get_id() for preserved and retrieved
> files.
> 
> The next commit lets file handlers make LUO track the file they retrieve
> into, which adds more users. The helpers keep the key and the -EBUSY
> behavior in one place.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

