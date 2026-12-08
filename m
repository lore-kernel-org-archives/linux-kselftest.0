Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.88.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743955;
	b=OPMzCYnnjuhHkSsrzSPJlOj5ERGTxtR7rJ5gVuZn/oTIF70632gtkwvkG8yKNqRTu6qy
	 AYeSSINoQrISFomvmGElq1NOnkgorgJtLZ/YATE5O+rcwy2iEJ+4kM3K/G2ff3ErLWLC1
	 OJfoRKLj9IiQBw+dpqvHGr94poavPzujnnQbooNs6R+S8jBn8lZQXBSOKMm6wwkKLo7gR
	 83uoBRoDgliguL2Fd+X6CmUHe6t7HBbKagpOklhkPFLEykALqhInA9atGkHoRuTmD2lob
	 +fHxPYjF/Tf7E2yCIO9ufg3G0fIhGy2MxHH2ovoUShOQbtDCh1ESZfUaoUaQR9vurjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743955;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=aVfO+pel14kTWHWnoSSKxFekEsxogzVoz9W0EpdITNs=;
	b=11CuzkIAIfb3v83jSziHt2t72lLj54BUX22y4WXe+WV0FmHh+VbOsDvivYpLLb/hlbYT
	 ZnYPIRTcUZDNdsmj7J32FnxCsBvN88PofHt0eXwW2SSo/9MoOwwAMs0VeDerlT1tdRRef
	 68J/Zas30CoYs1Cj4XB+IDEaJIalIGBnOe4Ot5BjGE++eZn1Q0DlgInM/kWMJK8kseT4M
	 0q9R1T8rapA5F/vF+w71+ZwEvmh2o66gyOmiEYW0x2LB9jTmbF/JLt5Fl/LAbuSHHV6Fe
	 dl3/KZkFxUxNmAd0hW79le2i7QRYyr/pE4qXwazu3kVxJzqckhBUFI8zyupVeUaQYng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=pWqcknR7;
	arc=none smtp.remote-ip=57.103.88.221
Received: from outbound.ci.icloud.com (ci-2002i-snip4-11.eps.apple.com [57.103.88.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7B8606A32D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 15:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB7B8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=pWqcknR7
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-1 (Postfix) with ESMTPS id 05A07180013E;
	Tue, 08 Dec 2026 15:32:30 +0000 (UTC)
X-ICL-RepId: 01a25648-f2a2-77c2-99d2-02e0ef2c2de3
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1796743952; x=1828279952; bh=aVfO+pel14kTWHWnoSSKxFekEsxogzVoz9W0EpdITNs=; h=Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:x-icloud-hme; b=pWqcknR7+kzjTHJeqRpvKQKNMTbXQc13i7IsAeDbn/YYHOkqDdGGHZ6BvaekS82t8OiF1omDYDrngDxluuJqKbWYowjbyZfqosn91J3HyXAJpA7R9pHoM1Iiid4fGigXfD0fWbakVCAq8xK11SgPhTJIjv2FI1GZR8MPwEj/bphCoGx4da0rGMHsopozJxTzOycXTPx/xw6KO9cKnUpZB9tm49V5R4WPnLwkpql9X8iKPa3jSZ5fsXsuchvG0ehp97G6VfbIzI9l3PDClPtTNSiER0EAblhPv2wNZrv1X63krzSbv8sI4KL4x2oJFX29Ch2Z0RCnLuflz1UPnUjWuQ==
mail-alias-created-date: 1621344842221
Received: from localhost (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-1 (Postfix) with ESMTPSA id D19C818000B9;
	Tue, 08 Dec 2026 15:32:28 +0000 (UTC)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 18:32:26 +0300
Message-Id: <DNFGKM24X14W.MRSGGXMZAMBQ@verdict.gg>
Cc: "David Ahern" <dsahern@kernel.org>, "David S. Miller"
 <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Willem de
 Bruijn" <willemb@google.com>, "Simon Horman" <horms@kernel.org>, "Shuah
 Khan" <shuah@kernel.org>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH net-next v5 1/2] ipv6: Cache pmtu for all paths of a
 multipath route
From: "Vladimir Vdovin" <deliran@verdict.gg>
To: "Ido Schimmel" <idosch@nvidia.com>, "Vladimir Vdovin"
 <deliran@verdict.gg>
X-Mailer: aerc 0.22.0
References: <20261202182545.19656-1-deliran@verdict.gg>
 <20261202182545.19656-2-deliran@verdict.gg>
 <20261208085303.GA858879@shredder>
In-Reply-To: <20261208085303.GA858879@shredder>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NCBTYWx0ZWRfX3ryfXdtgbvcF
 LxMGK4t1pBLObnsmxhw74rWSka99RjPo0lR1/n6E0ERmMeb2/o7N3lOi2Tsia3Q+vAfHDUeZI30
 0iyD+p+K9oMg/IAjy0Lm/wWAL/EBxUo=
X-Proofpoint-GUID: -inIUnJ3WJL1ewVqpGogvekOJUUipluU
X-Proofpoint-ORIG-GUID: -inIUnJ3WJL1ewVqpGogvekOJUUipluU
X-Authority-Info-Out: v=2.4 cv=bYr+w+PB c=1 sm=1 tr=0 ts=6b182310
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=FseGFa0Ubrda8wqeEFuV:22 a=0NB-3GSlFr1h2OzbEROb:22
 a=uIA97Uy947g2v6UCJGUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NCBTYWx0ZWRfX0X96O6bEqUDR
 SjXLmCr2p2plIKWdS2293gBFdtwwIojaq12I+7HBEP6+qlLUwmTGmUIPJqpI3xPRBiWmSbkBlkT
 wpBpZ6sArKoF2ClhnFEkRsrmb5dKmsxv9G6muKdqSpoe6qFGGD8dniWN6qubgD4rCSITBgsfg+Q
 fZqI9uoWKjeOAYL0v23EgBjniPQNfxCu8BXtCV5xYMrJ2s5UUUw+mq4jDDy0RBA3HbJN44i54a4
 O7Aw9WXh698F450dUzwb5f5bWTRPoGXp9z5t42w+oyUZqJyIuSjJoWZRsRDyaZUgbzi5kUtK/Lx
 9ZDE9nCoH1YuHwtPT4xn8uIvpNRbAsqSbP3NMFXWpiavX3lJ0OvYO8vcolagUQ=
X-JNJ: AAAAAAAB3vz+mFys9J7jn0gQhUtCrLuCjoYz35JpBGDPX3HfAX4ByGc2jImxVLO0KtZL4n
 AorbNOuxFALAtfMR286Bb3ISm6cTnosKYE3OHD4hfXgdHCvaNGXLLsl7TFA2R3wUsQef8t
 kY4205DCFY2jwHxdtx7AqDe7aIQnVE2Q/ob5QAg82tWYU2dxQ0oIUZnrNZtttWx09QW/qu
 JdiKKcIIjuGkS47NqX/rJVo4kx+LppRxE1Qc63Hpi661pO6sEUaVB923U27piquycr9XS7
 e2FPlyQoqFxV7+9ovFMGiJiAJZg09dKSs38Wey16CHjIwmYMkTnqxqL2AA6nn4mx8O1WVm
 lk78jScQ2CpWYmAqNeX5Ndk24p7gsZO2c9iXmnsVWtv001yF7IZo8MtW4oQ3sgmoSY9Pxy
 ItMOyTyn2F5lARqVF2wU4Y7oMOO0AtF4ZRBvi6gNhDsTf3YY+84Y2j/gzZfXtP2Z7LeuYk
 ANEK2/JXsZjB82a4G8ZM+XPlmvuxfpd7MaNE+cD27gTNMrrpr4q3xUNw31U4fY58daDQ7u
 x5z6gSPAHgpZ96kCKinQ/YPISFLbis0rgb5qUBCyoQlTK2hTSUoY3cJgZvaPplp8RDC09t
 LZfg4W52T8zBzGHjQwS84qbHRR/B0IpVCt0OC+a94sDq+zmLB5YI6lYs0koYHR8dSfSgR+
 dAv23MZ89Y/Wm2wn5PzptcHBLMSg8DJggXkN7/Rgpgxi433tco6TvTUf0WpFJnJQE1MgTj
 AWDdDPFGFs78x3fT/aBMesZxjHVP95wrGcSgj6fvN4lsPdxb/VZCax+4dcbDiRt8x0ZR9T
 MBdxvWvthhaU5j5nvkmlBQJIpund+ehHyaI0uxOBxT631qziASBb1haG0egVTciIOJT5pC
 1GZOopX/y+LpsDoaaZreMUUtNbDKoGJag93pPmXeV+C6qbggq6oRJlFd89SDM59LySAVKD
 e4wR9P8r7Y2dK5pKKdCbrpYsdlvUd9jCXy8SYH+3euEiP1lc2vpdtq8lGIJLbweVLPyB6U
 Y1yng4cXB4J0AQZyLKjF0ciKSxKtJFns9PXoshTw40yUIyfij0OqeCF8FXLmq+tnVmOt2e
 vhE7uXMlS+MOkZxFoUKxvTBGxuXlORDFM4YzrRwD+VFBNEdWJOE4r/Xcoh9aHtRN+HEhJo
 Z0a0K86INJDJMg1euwU7nR4fD4p6z2+9trWu8KJPQcBA85NcEAGix8MNWGP9uUuEibX5wU
 NzP7T1JY6GUd5dMspQSkUf4S6FRWIrFD8D3OfHZoWn4RU+Ci6VVZcgB4pIpOu7nqbNaQCl
 70XBlwVwdn4bFhaxW4CI3zNWiBZw==

On Tue, Dec 08, 2026 at 10:53:03AM +0200, Ido Schimmel wrote:
> It's a very unlikely case. It requires either a non-standard
> configuration (different nexthop MTUs, with the PMTU falling between
> them) or that the exception on the other nexthop was flushed or evicted
> while the one on the looked-up nexthop remained, which resolves once the
> latter expires. The added complexity is not worth it and it's consistent
> with IPv4.
>

Thanks, Ido. I=E2=80=99ll keep the early return and explain the corner case=
 in the v6 commit message.
