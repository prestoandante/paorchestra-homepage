import React, { useState } from "react";
import { motion } from "framer-motion";
import {
  Sparkles,
  Rocket,
  ShieldCheck,
  PhoneCall,
  Send,
  Mail,
  MapPin,
  Facebook,
  Instagram,
  Linkedin,
  Menu,
  X,
  ChevronRight,
  CheckCircle2,
  Users,
} from "lucide-react";
import { Button } from "@/components/ui/button";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Input } from "@/components/ui/input";
import { Textarea } from "@/components/ui/textarea";
import { Badge } from "@/components/ui/badge";

// -----------------------------
// Orchestra One-Page Website Template
// -----------------------------

export default function Website() {
  const [menuOpen, setMenuOpen] = useState(false);

  const concerts = [
    {
      title: "정기 연주회",
      date: "2025. 10. 05",
      place: "예술의전당 리사이틀홀",
    },
    {
      title: "향상 음악회",
      date: "2025. 11. 20",
      place: "부평 아트센터",
    },
  ];

  return (
    <div className="min-h-screen bg-gradient-to-b from-white to-slate-50 text-slate-900">
      {/* Header */}
      <header className="sticky top-0 z-50 backdrop-blur border-b border-slate-200/60 bg-white/70">
        <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
          <div className="flex h-16 items-center justify-between">
            <a href="#top" className="flex items-center gap-2 font-semibold">
              <div className="h-8 w-8 rounded-2xl bg-slate-900 text-white grid place-items-center">
                <Sparkles className="h-5 w-5" />
              </div>
              <span className="text-lg tracking-tight">프레스토안단테 오케스트라</span>
            </a>

            {/* Desktop nav */}
            <nav className="hidden md:flex items-center gap-6 text-sm">
              <a className="hover:text-slate-600" href="#about">소개</a>
              <a className="hover:text-slate-600" href="#concerts">공연 일정</a>
              <a className="hover:text-slate-600" href="#gallery">갤러리</a>
              <a className="hover:text-slate-600" href="#contact">문의</a>
              <Button className="rounded-2xl bg-rose-600 hover:bg-rose-700" size="sm">단원 모집 신청</Button>
            </nav>

            {/* Mobile nav */}
            <button
              className="md:hidden p-2 rounded-xl border border-slate-200"
              onClick={() => setMenuOpen((v) => !v)}
              aria-label="메뉴 열기"
            >
              {menuOpen ? <X className="h-5 w-5" /> : <Menu className="h-5 w-5" />}
            </button>
          </div>
        </div>

        {menuOpen && (
          <div className="md:hidden border-t border-slate-200 bg-white">
            <div className="mx-auto max-w-7xl px-4 py-3 flex flex-col gap-3">
              {[
                ["소개", "#about"],
                ["공연 일정", "#concerts"],
                ["갤러리", "#gallery"],
                ["문의", "#contact"],
              ].map(([label, href]) => (
                <a key={href} href={href as string} className="flex items-center justify-between py-2">
                  <span>{label}</span>
                  <ChevronRight className="h-4 w-4" />
                </a>
              ))}
              <Button className="rounded-2xl bg-rose-600 hover:bg-rose-700">단원 모집 신청</Button>
            </div>
          </div>
        )}
      </header>

      {/* Hero */}
      <section id="top" className="relative overflow-hidden">
        <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8 py-24 sm:py-28">
          <div className="grid lg:grid-cols-2 gap-10 items-center">
            <div>
              <motion.h1
                initial={{ opacity: 0, y: 10 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ duration: 0.6 }}
                className="text-4xl sm:text-5xl font-extrabold tracking-tight leading-tight"
              >
                아마추어 오케스트라의 즐거움
                <span className="block text-slate-600">프레스토안단테와 함께</span>
              </motion.h1>
              <p className="mt-5 text-slate-600 text-lg">
                음악을 사랑하는 사람들이 모여 함께 연주하고 성장하는 오케스트라입니다.
              </p>
              <div className="mt-8 flex items-center gap-3">
                <Button size="lg" className="rounded-2xl bg-rose-600 hover:bg-rose-700">
                  <Users className="h-5 w-5 mr-2" /> 단원 모집 신청
                </Button>
                <a href="#concerts" className="text-sm underline underline-offset-4">공연 일정 보기</a>
              </div>
            </div>

            <motion.div
              initial={{ opacity: 0, scale: 0.98 }}
              animate={{ opacity: 1, scale: 1 }}
              transition={{ duration: 0.6, delay: 0.1 }}
              className="relative"
            >
              <div className="aspect-[4/3] overflow-hidden rounded-2xl border border-slate-200 shadow-sm">
                <img
                  src="https://picsum.photos/seed/orchestra/1200/900"
                  alt="오케스트라 공연 사진"
                  className="h-full w-full object-cover"
                />
              </div>
            </motion.div>
          </div>
        </div>
      </section>

      {/* Concerts */}
      <section id="concerts" className="py-16 sm:py-20 border-t border-slate-200/60 bg-white">
        <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
          <h2 className="text-2xl sm:text-3xl font-bold tracking-tight mb-6">공연 일정</h2>
          <div className="grid md:grid-cols-2 gap-6">
            {concerts.map((c) => (
              <Card key={c.title} className="rounded-2xl">
                <CardHeader>
                  <CardTitle>{c.title}</CardTitle>
                </CardHeader>
                <CardContent>
                  <p className="text-slate-700">날짜: {c.date}</p>
                  <p className="text-slate-700">장소: {c.place}</p>
                </CardContent>
              </Card>
            ))}
          </div>
        </div>
      </section>

      {/* Gallery */}
      <section id="gallery" className="py-16 sm:py-20">
        <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
          <h2 className="text-2xl sm:text-3xl font-bold tracking-tight mb-6">갤러리</h2>
          <div className="grid md:grid-cols-3 gap-6">
            {[1, 2, 3, 4, 5, 6].map((i) => (
              <img
                key={i}
                src={`https://picsum.photos/seed/gallery${i}/600/400`}
                alt={`갤러리 ${i}`}
                className="rounded-2xl border border-slate-200 shadow-sm object-cover"
              />
            ))}
          </div>
        </div>
      </section>

      {/* Contact */}
      <section id="contact" className="py-16 sm:py-20 border-t border-slate-200/60 bg-white">
        <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
          <div className="grid lg:grid-cols-2 gap-10">
            <div>
              <h2 className="text-2xl sm:text-3xl font-bold tracking-tight">문의 및 단원 모집</h2>
              <p className="mt-3 text-slate-600">
                프레스토안단테 오케스트라와 함께하고 싶으신 분은 아래 폼을 작성해주세요.
              </p>
              <div className="mt-6 space-y-3 text-sm text-slate-700">
                <div className="flex items-center gap-2"><Mail className="h-4 w-4" /> paorchestra@naver.com</div>
                <div className="flex items-center gap-2"><PhoneCall className="h-4 w-4" /> 010-1234-5678</div>
                <div className="flex items-center gap-2"><MapPin className="h-4 w-4" /> Seoul, Republic of Korea</div>
                <div className="flex items-center gap-3 pt-2">
                  <a href="https://cafe.naver.com/paorchestra" target="_blank" rel="noreferrer" aria-label="네이버 카페">
                    <Users className="h-5 w-5" />
                  </a>
                  <a href="#" aria-label="facebook"><Facebook className="h-5 w-5" /></a>
                  <a href="#" aria-label="instagram"><Instagram className="h-5 w-5" /></a>
                </div>
              </div>
            </div>

            <Card className="rounded-2xl">
              <CardHeader>
                <CardTitle>단원 모집 신청</CardTitle>
              </CardHeader>
              <CardContent>
                <form
                  onSubmit={(e) => {
                    e.preventDefault();
                    alert("단원 모집 신청이 제출되었습니다.");
                  }}
                  className="grid gap-4"
                >
                  <div className="grid gap-2">
                    <label className="text-sm">이름</label>
                    <Input placeholder="홍길동" required />
                  </div>
                  <div className="grid gap-2">
                    <label className="text-sm">이메일</label>
                    <Input type="email" placeholder="you@example.com" required />
                  </div>
                  <div className="grid gap-2">
                    <label className="text-sm">지원 파트</label>
                    <Input placeholder="예: 바이올린, 첼로" required />
                  </div>
                  <div className="grid gap-2">
                    <label className="text-sm">간단한 자기소개</label>
                    <Textarea rows={5} placeholder="경력, 지원 동기 등을 적어주세요." required />
                  </div>
                  <Button type="submit" className="rounded-2xl w-full bg-rose-600 hover:bg-rose-700">
                    <Send className="h-4 w-4 mr-2" /> 신청하기
                  </Button>
                </form>
              </CardContent>
            </Card>
          </div>
        </div>
      </section>

      {/* Footer */}
      <footer className="py-10">
        <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
          <div className="flex flex-col md:flex-row items-center justify-between gap-4">
            <p className="text-sm text-slate-600">© {new Date().getFullYear()} 프레스토안단테 오케스트라. All rights reserved.</p>
            <div className="text-xs text-slate-500 flex items-center gap-3">
              <a href="#" className="hover:underline">이용약관</a>
              <a href="#" className="hover:underline">개인정보처리방침</a>
            </div>
          </div>
        </div>
      </footer>
    </div>
  );
}
