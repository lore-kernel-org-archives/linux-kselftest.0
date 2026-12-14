Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211008;
	b=k4rrgRdj8lb85JswRgZUn8oC8Iiq8IvnUn33EkuK7SBl3jwWPS9R2VRkUo2iXltbkrB/
	 +PbAjx9jn+0uYT7A+Au875PueXchSsqbv6O01zN5OJJRcCh/m5Y+aqpECC47lsL1Ckh4u
	 h8r+sb1I3lO4mH73RmeGbbbfod5Z0EyfW0k1Xlpw2u3kn+jTF6uDrkFGbnSRPnplpXG2m
	 j+s3tY7Lx0iddxtbh4FMdgrEgralvjFBiS3TAAIjN31mzf2edsXaPp/riC4YVkRCZtxYA
	 IRBPw671OcGky6WEFJjMdXuqMYMAKyNtugSnGikO4jVNh8VkA11MIhQPRrb9gyAmvCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211008;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0+PZoYCAAMlV8IwjQF8wFYI5MKF/H727lE1uUK9oXWs=;
	b=zzQSv6tsH+GAU+lxplotCXym4lXES2lgzWNuC1+RC69AV/sajZayvVNv62JhapWYNrh2
	 DQCH/GIYuDbhAQWHjrEp+KEVFTdinm3dHkWi1OZ4c75y8Xtgf2K497Sv6wyRfd8COUzMP
	 FqnywB6Aqkdm0OO4OvRiDTbsAVHURFHylAbNU1VEw9dJUPQYVjX/vXayawU0U5ghTo6U7
	 xtLzmEf6n9Ep+dTHii0Fi3CR5U+c6fmkEzLSt1lkIpOYg+gA0Lhzz1LeQ4u0xFyEmry2X
	 OfcI81rHoFyA3V5RjQPun8ngjUhQjPvcDexmICrfS5RCx+SrthZjwl0xwSjJggIzvwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKb6Xj6W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C31D606A331;
	Mon, 14 Dec 2026 01:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKb6Xj6W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C23D1F0156D;
	Mon, 14 Dec 2026 01:16:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211008;
	bh=0+PZoYCAAMlV8IwjQF8wFYI5MKF/H727lE1uUK9oXWs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=TKb6Xj6WS11bFuqObGoxyKz1rshg/DEmqfMPgHZfHdbwnsbU6q+1Hjz2TRmD9AI0C
	 XFk8z9yJz245iA1o9iOHhxg5Z9/A3lpulTLITjDzymSYeJ6iU1tqkpX52/XQBFADvZ
	 Fg/JyKUCqGK+nJn21odmhYUKh1uMTgnoCVgM5ve75HW/GU45duL9JNwXAFKTp4+R53
	 2PUj2Fz4/uRojlyvHoI3f0kXtOMytKPmYOXWg6Sz94VfXl3tZ/j1ZJoTpEq49zeXWl
	 ExFvWLqpE4hExVyO7/dvReqL7qDlhKaXNV8GYnxlpMiG7lv94rotSq95Cqtvvu90KR
	 jqwTd9Pok5TOg==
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
Subject: Re: [PATCH v5 13/18] selftests/liveupdate: Test which tmpfs files
 can be preserved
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
In-Reply-To: <20261123233924.3970932-14-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-14-dmatlack@google.com>
Date: Sun, 13 Dec 2026 20:16:34 -0500
Message-Id: <179721099444.2127881.15814238055796055059.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=721; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=hW7VJKW4HnLFl8Fb5Hb7UjthweZRcM0BA/2x4IxmSfQ=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH0N1174ub5BrjZfuA+RqPtc1Du0mqPKw9qZFS
 LyulJdVYrCJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9DdQAKCRC7dyhM23N6
 3sIBD/42F0dorX7ZOzwXB3uQi32rbh6xYerWK6iSD8QOml/kPjPSBwFWSVf0cLEs88XdYBqpU1O
 RsZ6VnYQY0pu6A4KaGYxl4lcEBlwhlqzFfux3hp5iMnRs9fxra+MIYWLBtKc0AfLhyA5He8GUOw
 rmTWIhTpGLAtfZSgSMezc52rsJkjZJYWH0uGcIRnoofbpuhImIcsNzo6qHumBVpuXm8yTwc5HO/
 QrnQVAcp7MXpeqENuo6TOlesP5wA61mDUy/q31+90YPGdQGvPifmfv03T39yUjayhkHodMG/u+O
 rCatvP6SVeHrqyG5qoZ5eVbqoM5haJI0eqqQ2c8/O5H97/ZaJwsQn3EPWwDTCDeQYjX78hsMzSt
 8XZV0e4HuclDnykT3qvLLwxHO+FmxW639mvzrpcB1fo/+sFs0FxArdMOO7YAOH9HGjn2bRyhXNO
 +5bIFODEGdJ5umsu/Lx0yBYM/xSFUAFTBBG9wAlBO9jOOpIArB88D0Fp5MYur8Rzfu+64P7V3yn
 E3mpOx/EyZc84BaOnX1fk776kPndqY9Jn6hEncEvh/hKx9JHA1W3FxXgaiYyMF4CftPe08TXMXj
 G/MGQ8Cc6sNuaqdeD3HAnTdZkf4HvZKBgE+E+H/H6mkMG3s6mh+IF+VLmOI0XgaSq5i6W4bNCTg
 Yh+6Vefik/QRtBA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 23 Nov 2026 23:39:18 +0000, David Matlack <dmatlack@google.com> wrote:
> Add tests to liveupdate.c for the checks done when preserving a tmpfs
> file: A file can be preserved through a read-only fd, but not a
> write-only fd. Preserving it requires permission to write to it, except
> for the owner of an immutable file or of a file on a read-only
> superblock. Append-only files can't be preserved, and files can be
> preserved through a read-only mount. Also check that operations that
> would change the size of a preserved file fail with -EPERM until the
> file is unpreserved, while reads and writes within the file work.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

